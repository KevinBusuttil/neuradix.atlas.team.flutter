/*
Atlas AX posting qualification follow-up 1.1. SQL Server 2012 / AX 2012 R3.
Run in the AX application database in one session. Application tables are
SELECT-only; all created/changed tables are local temporary tables in tempdb.
This focuses on grouped rebate modes, stock/cost-settlement usage and explicitly
requested journal headers. It does not repeat the full GL usage aggregation.
The public template has generic scope inputs and no private journal IDs.
Use a private configured copy for installation scope and requested entry IDs.
Static checks only: this follow-up has not been executed against AX.
Keep all results and Messages private. See AX2012_DATA_COLLECTION.md.
*/
SET NOCOUNT ON;
SET XACT_ABORT ON;

-- Edit only these inputs. Use ONE company selector; both NULL means all.
DECLARE @Company nvarchar(4) = NULL;       -- e.g. your AX company code
DECLARE @Companies nvarchar(4000) = NULL; -- optional comma-separated company codes
DECLARE @Partition bigint = NULL;         -- NULL = all partitions
DECLARE @LedgerRecId bigint = NULL;       -- optional narrower ledger filter
DECLARE @FromDate date = '20250101';
DECLARE @ToDateExclusive date = '20270101';
DECLARE @IncludeStockUsage bit = 1;       -- optional additional InventTrans scan
DECLARE @IncludeVoucherExamples bit = 1;  -- complete GL lines for requested entry IDs

IF @FromDate >= @ToDateExclusive
BEGIN
    RAISERROR('Check the date interval.',16,1);
    RETURN;
END;
SET @Company = NULLIF(LTRIM(RTRIM(@Company)),N'');
SET @Companies = NULLIF(LTRIM(RTRIM(@Companies)),N'');
IF (@Company IS NOT NULL AND @Companies IS NOT NULL)
   OR CHARINDEX(N',',COALESCE(@Company,N''))>0
BEGIN
    RAISERROR('Use either @Company for one code or @Companies for a comma-separated list.',16,1);
    RETURN;
END;

-- Remove only temporary results left by an earlier execution in this session.
IF OBJECT_ID('tempdb..#Required') IS NOT NULL DROP TABLE #Required;
IF OBJECT_ID('tempdb..#Scope') IS NOT NULL DROP TABLE #Scope;
IF OBJECT_ID('tempdb..#RequestedCompanies') IS NOT NULL DROP TABLE #RequestedCompanies;

CREATE TABLE #RequestedCompanies(Company nvarchar(4) COLLATE DATABASE_DEFAULT PRIMARY KEY);
IF @Company IS NOT NULL
    INSERT #RequestedCompanies VALUES(UPPER(@Company));
IF @Companies IS NOT NULL
BEGIN
    -- Escape XML characters before splitting; tokens are data, never SQL text.
    DECLARE @CompanyXml xml,@EscapedCompanies nvarchar(max);
    SELECT @EscapedCompanies=(SELECT @Companies AS [text()] FOR XML PATH(''));
    SET @CompanyXml=CONVERT(xml,N'<r><c>'+REPLACE(@EscapedCompanies,N',',N'</c><c>')+N'</c></r>');
    IF EXISTS(SELECT 1 FROM @CompanyXml.nodes(N'/r/c') x(n)
       WHERE LEN(LTRIM(RTRIM(n.value(N'.',N'nvarchar(4000)')))) NOT BETWEEN 1 AND 4)
    BEGIN
        RAISERROR('Each requested company code must contain 1 to 4 characters; empty list entries are not allowed.',16,1);
        RETURN;
    END;
    INSERT #RequestedCompanies
    SELECT DISTINCT UPPER(LTRIM(RTRIM(n.value(N'.',N'nvarchar(4000)'))))
    FROM @CompanyXml.nodes(N'/r/c') x(n);
END;

CREATE TABLE #Required(TableName sysname COLLATE DATABASE_DEFAULT,
                       ColumnName sysname COLLATE DATABASE_DEFAULT);
INSERT #Required VALUES
 (N'LEDGER',N'RECID'),(N'LEDGER',N'PARTITION'),(N'LEDGER',N'PRIMARYFORLEGALENTITY'),
 (N'LEDGER',N'NAME'),(N'LEDGER',N'CHARTOFACCOUNTS'),
 (N'LEDGER',N'ACCOUNTINGCURRENCY'),(N'LEDGER',N'REPORTINGCURRENCY'),
 (N'GENERALJOURNALENTRY',N'RECID'),(N'GENERALJOURNALENTRY',N'PARTITION'),
 (N'GENERALJOURNALENTRY',N'LEDGER'),(N'GENERALJOURNALENTRY',N'ACCOUNTINGDATE'),
 (N'GENERALJOURNALENTRY',N'JOURNALCATEGORY'),(N'GENERALJOURNALENTRY',N'POSTINGLAYER'),
 (N'GENERALJOURNALENTRY',N'SUBLEDGERVOUCHER'),(N'GENERALJOURNALENTRY',N'SUBLEDGERVOUCHERDATAAREAID'),
 (N'GENERALJOURNALACCOUNTENTRY',N'RECID'),(N'GENERALJOURNALACCOUNTENTRY',N'PARTITION'),
 (N'GENERALJOURNALACCOUNTENTRY',N'GENERALJOURNALENTRY'),(N'GENERALJOURNALACCOUNTENTRY',N'POSTINGTYPE'),
 (N'GENERALJOURNALACCOUNTENTRY',N'MAINACCOUNT'),(N'GENERALJOURNALACCOUNTENTRY',N'LEDGERDIMENSION'),
 (N'GENERALJOURNALACCOUNTENTRY',N'ISCREDIT'),(N'GENERALJOURNALACCOUNTENTRY',N'ISCORRECTION'),
 (N'GENERALJOURNALACCOUNTENTRY',N'ACCOUNTINGCURRENCYAMOUNT'),(N'GENERALJOURNALACCOUNTENTRY',N'REPORTINGCURRENCYAMOUNT'),
 (N'GENERALJOURNALACCOUNTENTRY',N'TRANSACTIONCURRENCYCODE'),(N'GENERALJOURNALACCOUNTENTRY',N'TRANSACTIONCURRENCYAMOUNT'),
 (N'DIMENSIONATTRIBUTEVALUECOMBINATION',N'RECID'),(N'DIMENSIONATTRIBUTEVALUECOMBINATION',N'PARTITION'),
 (N'DIMENSIONATTRIBUTEVALUECOMBINATION',N'MAINACCOUNT'),(N'DIMENSIONATTRIBUTEVALUECOMBINATION',N'DISPLAYVALUE'),
 (N'MAINACCOUNT',N'RECID'),(N'MAINACCOUNT',N'PARTITION'),(N'MAINACCOUNT',N'MAINACCOUNTID'),
 (N'MAINACCOUNT',N'NAME'),(N'MAINACCOUNT',N'LEDGERCHARTOFACCOUNTS');

IF EXISTS(SELECT 1 FROM #Required r
          WHERE NOT EXISTS(SELECT 1 FROM sys.columns c
            WHERE c.object_id=OBJECT_ID(N'dbo.'+QUOTENAME(r.TableName))
              AND c.name=r.ColumnName))
BEGIN
    SELECT N'00_MISSING_CORE_SCHEMA' AS ResultSet,r.*
    FROM #Required r
    WHERE NOT EXISTS(SELECT 1 FROM sys.columns c
      WHERE c.object_id=OBJECT_ID(N'dbo.'+QUOTENAME(r.TableName)) AND c.name=r.ColumnName);
    RAISERROR('Required AX R3 schema is missing or not visible. Return the schema result; no posting extraction ran.',16,1);
    RETURN;
END;

CREATE TABLE #Scope(PartitionId bigint NOT NULL,LedgerRecId bigint NOT NULL,
 Company nvarchar(4) COLLATE DATABASE_DEFAULT NULL,
 LedgerName nvarchar(100) COLLATE DATABASE_DEFAULT NULL,
 ChartOfAccounts bigint NULL,AccountingCurrency nvarchar(10) NULL,
 ReportingCurrency nvarchar(10) NULL,PRIMARY KEY(PartitionId,LedgerRecId));

-- AX inheritance layout differs between databases. Never use the source-voucher
-- company as a substitute for the accounting ledger's legal entity.
DECLARE @CompanyTable sysname=NULL,@Sql nvarchar(max);
IF COL_LENGTH('dbo.DIRPARTYTABLE','DATAAREA') IS NOT NULL
   AND COL_LENGTH('dbo.DIRPARTYTABLE','PARTITION') IS NOT NULL
    SET @CompanyTable=N'DIRPARTYTABLE';
ELSE IF COL_LENGTH('dbo.COMPANYINFO','DATAAREA') IS NOT NULL
   AND COL_LENGTH('dbo.COMPANYINFO','PARTITION') IS NOT NULL
    SET @CompanyTable=N'COMPANYINFO';
IF @CompanyTable IS NULL
BEGIN
    SELECT N'00_LEGAL_ENTITY_SCHEMA' AS ResultSet,t.name AS TableName,c.name AS ColumnName
    FROM sys.tables t JOIN sys.columns c ON c.object_id=t.object_id
    WHERE t.name IN(N'LEDGER',N'DIRPARTYTABLE',N'COMPANYINFO',N'OMINTERNALORGANIZATION')
    ORDER BY t.name,c.column_id;
    RAISERROR('Cannot resolve ledger legal entity safely. Return the schema result before proceeding.',16,1);
    RETURN;
END;
SET @Sql=N'INSERT #Scope
SELECT l.PARTITION,l.RECID,ci.DATAAREA,l.NAME,l.CHARTOFACCOUNTS,l.ACCOUNTINGCURRENCY,l.REPORTINGCURRENCY
FROM dbo.LEDGER l LEFT JOIN dbo.'+QUOTENAME(@CompanyTable)+N' ci
 ON ci.RECID=l.PRIMARYFORLEGALENTITY AND ci.PARTITION=l.PARTITION
WHERE (@p IS NULL OR l.PARTITION=@p) AND (@l IS NULL OR l.RECID=@l)
 AND (NOT EXISTS(SELECT 1 FROM #RequestedCompanies)
      OR EXISTS(SELECT 1 FROM #RequestedCompanies r WHERE r.Company=UPPER(ci.DATAAREA)));';
EXEC sys.sp_executesql @Sql,N'@p bigint,@l bigint',@Partition,@LedgerRecId;
IF NOT EXISTS(SELECT 1 FROM #Scope)
BEGIN
    RAISERROR('No ledger matches the company/partition/ledger filters.',16,1);
    RETURN;
END;
IF EXISTS(SELECT 1 FROM #RequestedCompanies r
          WHERE NOT EXISTS(SELECT 1 FROM #Scope s WHERE UPPER(s.Company)=r.Company))
BEGIN
    SELECT N'00_REQUESTED_COMPANY_WITHOUT_LEDGER' AS ResultSet,r.Company AS RequestedCompany,
           @Partition AS RequestedPartition,@LedgerRecId AS RequestedLedger
    FROM #RequestedCompanies r
    WHERE NOT EXISTS(SELECT 1 FROM #Scope s WHERE UPPER(s.Company)=r.Company);
    RAISERROR('A requested company has no ledger under the selected partition/ledger filters. Review the missing-company result.',16,1);
    RETURN;
END;
IF EXISTS(SELECT 1 FROM #Scope WHERE Company IS NULL OR Company=N'')
BEGIN
    SELECT N'00_UNRESOLVED_LEDGER_COMPANY' AS ResultSet,* FROM #Scope WHERE Company IS NULL OR Company=N'';
    RAISERROR('A selected ledger has no legal-entity company mapping. Narrow the ledger filter or resolve the mapping.',16,1);
    RETURN;
END;

SELECT N'13_FOLLOWUP_SCOPE' AS ResultSet,DB_NAME() AS DatabaseName,GETUTCDATE() AS ExtractedAtUtc,
 @FromDate AS FromDateInclusive,@ToDateExclusive AS ToDateExclusive,@Company AS RequestedCompany,
 @Companies AS RequestedCompanies,@Partition AS RequestedPartition,@LedgerRecId AS RequestedLedger;
SELECT N'13_LEDGER_SCOPE' AS ResultSet,* FROM #Scope ORDER BY PartitionId,Company,LedgerRecId;

IF OBJECT_ID('tempdb..#Enum') IS NOT NULL DROP TABLE #Enum;
IF OBJECT_ID('tempdb..#EvidenceRequests') IS NOT NULL DROP TABLE #EvidenceRequests;
IF OBJECT_ID('tempdb..#EvidenceHeaders') IS NOT NULL DROP TABLE #EvidenceHeaders;
IF OBJECT_ID('tempdb..#EvidenceCounts') IS NOT NULL DROP TABLE #EvidenceCounts;
CREATE TABLE #Enum(EnumName nvarchar(60) COLLATE DATABASE_DEFAULT,EnumValue int,
 Symbol nvarchar(100) COLLATE DATABASE_DEFAULT,PRIMARY KEY(EnumName,EnumValue));
INSERT #Enum VALUES
(N'InventTransType',0,N'Sales'),(N'InventTransType',2,N'Production'),(N'InventTransType',3,N'Purch'),(N'InventTransType',4,N'InventTransaction'),(N'InventTransType',5,N'InventLossProfit'),(N'InventTransType',6,N'InventTransfer'),(N'InventTransType',7,N'SummedUp'),(N'InventTransType',8,N'ProdLine'),(N'InventTransType',9,N'BOMLine'),(N'InventTransType',10,N'BOMMain'),(N'InventTransType',11,N'WMSOrder'),(N'InventTransType',12,N'Project'),(N'InventTransType',13,N'InventCounting'),(N'InventTransType',14,N'WMSTransport'),(N'InventTransType',15,N'QuarantineOrder'),(N'InventTransType',20,N'Asset'),(N'InventTransType',21,N'TransferOrderShip'),(N'InventTransType',22,N'TransferOrderReceive'),(N'InventTransType',23,N'TransferOrderScrap'),(N'InventTransType',24,N'SalesQuotation'),(N'InventTransType',25,N'QualityOrder'),(N'InventTransType',26,N'Blocking'),(N'InventTransType',27,N'KanbanJobProcess'),(N'InventTransType',28,N'KanbanJobTransferReceipt'),(N'InventTransType',29,N'KanbanJobTransferIssue'),(N'InventTransType',30,N'KanbanJobPickingList'),(N'InventTransType',31,N'KanbanJobWIP'),(N'InventTransType',32,N'KanbanEmptied'),(N'InventTransType',100,N'PmfProdCoBy'),(N'InventTransType',101,N'ProdRelease_RU'),(N'InventTransType',102,N'FixedAssets_RU'),(N'InventTransType',150,N'Statement'),(N'InventTransType',103,N'Assembling_JP'),(N'InventTransType',201,N'WHSWork'),(N'InventTransType',202,N'WHSQuarantine'),(N'InventTransType',203,N'WHSContainer');

SELECT N'13_FIELD_METADATA' AS ResultSet,t.name AS TableName,c.name AS ColumnName,
 TYPE_NAME(c.system_type_id) AS SqlType,c.max_length,c.precision,c.scale
FROM sys.tables t JOIN sys.columns c ON c.object_id=t.object_id
WHERE t.schema_id=SCHEMA_ID(N'dbo')
 AND ((t.name=N'CASHDISC' AND c.name LIKE N'PERCENT%')
   OR (t.name=N'LEDGERPARAMETERS' AND c.name LIKE N'%LEDGERDIMENSION%'))
ORDER BY t.name,c.column_id;

-- Aggregate the entire scoped agreement population by posting mode and validity.
-- No customer/item eligibility relation rows are exported and no row cap is used.
DELETE #Required;
INSERT #Required VALUES
 (N'PDSREBATEAGREEMENT',N'PARTITION'),(N'PDSREBATEAGREEMENT',N'DATAAREAID'),
 (N'PDSREBATEAGREEMENT',N'RECID'),(N'PDSREBATEAGREEMENT',N'VALIDFROM'),(N'PDSREBATEAGREEMENT',N'VALIDTO'),
 (N'PDSREBATEAGREEMENT',N'PDSPAYMTTYPE'),(N'PDSREBATEAGREEMENT',N'PDSREBATEPROGRAMTYPE'),
 (N'PDSREBATEAGREEMENT',N'ISTAXABLE'),(N'PDSREBATEAGREEMENT',N'PDSCUMULATESALESBY'),
 (N'PDSREBATEAGREEMENT',N'PDSAPPROVALREQUIRED'),(N'PDSREBATEAGREEMENT',N'VALIDATED'),
 (N'PDSREBATEAGREEMENT',N'LEDGERDIMENSION'),(N'PDSREBATEAGREEMENT',N'OFFSETLEDGERDIMENSION'),
 (N'PDSREBATEAGREEMENT',N'REBATECURRENCY'),(N'PDSREBATEAGREEMENT',N'PDSREBATETYPE');
IF EXISTS(SELECT 1 FROM #Required r WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL)
    SELECT N'14_REBATE_MISSING_SCHEMA' AS ResultSet,* FROM #Required r
    WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL;
ELSE
BEGIN
    SET @Sql=N';WITH Modes AS
    (SELECT a.*,CASE WHEN a.VALIDFROM IS NULL OR a.VALIDTO IS NULL THEN N''Unknown validity''
      WHEN a.VALIDTO<a.VALIDFROM THEN N''Invalid validity range''
      WHEN a.VALIDTO<@d1 THEN N''Ends before selected period''
      WHEN a.VALIDFROM>=@d2 THEN N''Starts after selected period''
      ELSE N''Overlaps selected period'' END AS ValidityBucket
     FROM dbo.PDSREBATEAGREEMENT a
     WHERE EXISTS(SELECT 1 FROM #Scope s WHERE s.PartitionId=a.PARTITION AND s.Company=a.DATAAREAID))
    SELECT N''14_REBATE_PROFILE_SUMMARY'' AS ResultSet,PARTITION,DATAAREAID AS Company,ValidityBucket,
     PDSPAYMTTYPE,PDSREBATEPROGRAMTYPE,PDSREBATETYPE,ISTAXABLE,PDSCUMULATESALESBY,
     PDSAPPROVALREQUIRED,VALIDATED,LEDGERDIMENSION,OFFSETLEDGERDIMENSION,REBATECURRENCY,
     COUNT_BIG(*) AS AgreementRows,
     SUM(CONVERT(bigint,CASE WHEN VALIDFROM<=DATEADD(day,-1,@d2)
                          AND VALIDTO>=DATEADD(day,-1,@d2) THEN 1 ELSE 0 END)) AS ValidAtPeriodEndRows,
     MIN(VALIDFROM) AS EarliestValidFrom,MAX(VALIDFROM) AS LatestValidFrom,
     MIN(VALIDTO) AS EarliestValidTo,MAX(VALIDTO) AS LatestValidTo,MIN(RECID) AS ExampleAgreementRecId
    FROM Modes GROUP BY PARTITION,DATAAREAID,ValidityBucket,PDSPAYMTTYPE,PDSREBATEPROGRAMTYPE,
     PDSREBATETYPE,ISTAXABLE,PDSCUMULATESALESBY,PDSAPPROVALREQUIRED,VALIDATED,
     LEDGERDIMENSION,OFFSETLEDGERDIMENSION,REBATECURRENCY
    ORDER BY PARTITION,DATAAREAID,ValidityBucket,PDSPAYMTTYPE,PDSREBATETYPE OPTION(RECOMPILE);';
    EXEC sys.sp_executesql @Sql,N'@d1 date,@d2 date',@FromDate,@ToDateExclusive;
END;

-- Optional stock-origin usage includes financial OR physical dates in range,
-- once per InventTrans record. Amounts are CURRENT cumulative cost fields.
IF @IncludeStockUsage=1
BEGIN
    DELETE #Required;
    INSERT #Required VALUES
     (N'INVENTTRANS',N'PARTITION'),(N'INVENTTRANS',N'DATAAREAID'),(N'INVENTTRANS',N'INVENTTRANSORIGIN'),
     (N'INVENTTRANS',N'DATEFINANCIAL'),(N'INVENTTRANS',N'DATEPHYSICAL'),(N'INVENTTRANS',N'QTY'),
     (N'INVENTTRANS',N'STATUSISSUE'),(N'INVENTTRANS',N'STATUSRECEIPT'),
     (N'INVENTTRANS',N'COSTAMOUNTPHYSICAL'),(N'INVENTTRANS',N'COSTAMOUNTPOSTED'),(N'INVENTTRANS',N'COSTAMOUNTADJUSTMENT'),
     (N'INVENTTRANSORIGIN',N'PARTITION'),(N'INVENTTRANSORIGIN',N'DATAAREAID'),
     (N'INVENTTRANSORIGIN',N'RECID'),(N'INVENTTRANSORIGIN',N'REFERENCECATEGORY');
    IF EXISTS(SELECT 1 FROM #Required r WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL)
        SELECT N'15_STOCK_USAGE_MISSING_SCHEMA' AS ResultSet,* FROM #Required r
        WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL;
    ELSE
    BEGIN
        SET @Sql=N'SELECT N''15_ACTUAL_STOCK_ORIGIN_USAGE'' AS ResultSet,
 i.PARTITION,i.DATAAREAID AS Company,o.REFERENCECATEGORY,en.Symbol AS OriginFromReference,
 i.STATUSISSUE,i.STATUSRECEIPT,CASE WHEN i.QTY>0 THEN N''Receipt'' WHEN i.QTY<0 THEN N''Issue'' ELSE N''Zero'' END AS Direction,
 COUNT_BIG(*) AS TransactionRows,
 SUM(CONVERT(decimal(38,16),i.COSTAMOUNTPHYSICAL)) AS CurrentPhysicalCostField,
 SUM(CONVERT(decimal(38,16),i.COSTAMOUNTPOSTED)) AS CurrentPostedCostField,
 SUM(CONVERT(decimal(38,16),i.COSTAMOUNTADJUSTMENT)) AS CurrentAdjustmentCostField
FROM dbo.INVENTTRANS i LEFT JOIN dbo.INVENTTRANSORIGIN o
 ON o.PARTITION=i.PARTITION AND o.DATAAREAID=i.DATAAREAID AND o.RECID=i.INVENTTRANSORIGIN
LEFT JOIN #Enum en ON en.EnumName=N''InventTransType'' AND en.EnumValue=o.REFERENCECATEGORY
WHERE EXISTS(SELECT 1 FROM #Scope s WHERE s.PartitionId=i.PARTITION AND s.Company=i.DATAAREAID)
 AND ((i.DATEFINANCIAL>=@d1 AND i.DATEFINANCIAL<@d2) OR (i.DATEPHYSICAL>=@d1 AND i.DATEPHYSICAL<@d2))
GROUP BY i.PARTITION,i.DATAAREAID,o.REFERENCECATEGORY,en.Symbol,i.STATUSISSUE,i.STATUSRECEIPT,
 CASE WHEN i.QTY>0 THEN N''Receipt'' WHEN i.QTY<0 THEN N''Issue'' ELSE N''Zero'' END
ORDER BY i.PARTITION,i.DATAAREAID,o.REFERENCECATEGORY,i.STATUSISSUE,i.STATUSRECEIPT,Direction OPTION(RECOMPILE);';
        EXEC sys.sp_executesql @Sql,N'@d1 date,@d2 date',@FromDate,@ToDateExclusive;
    END;
    -- Dated cost settlements can affect older movements outside this interval.
    DELETE #Required;
    INSERT #Required VALUES
     (N'INVENTSETTLEMENT',N'PARTITION'),(N'INVENTSETTLEMENT',N'DATAAREAID'),
     (N'INVENTSETTLEMENT',N'TRANSDATE'),(N'INVENTSETTLEMENT',N'POSTED'),
     (N'INVENTSETTLEMENT',N'CANCELLED'),(N'INVENTSETTLEMENT',N'SETTLETYPE'),
     (N'INVENTSETTLEMENT',N'OPERATIONSPOSTING'),(N'INVENTSETTLEMENT',N'BALANCESHEETPOSTING'),
     (N'INVENTSETTLEMENT',N'COSTAMOUNTADJUSTMENT'),(N'INVENTSETTLEMENT',N'COSTAMOUNTSETTLED');
    IF EXISTS(SELECT 1 FROM #Required r WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL)
        SELECT N'15B_COST_SETTLEMENT_MISSING_SCHEMA' AS ResultSet,* FROM #Required r
        WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL;
    ELSE
    BEGIN
        SET @Sql=N'SELECT N''15B_DATED_COST_SETTLEMENT_USAGE'' AS ResultSet,
 i.PARTITION,i.DATAAREAID AS Company,i.POSTED,i.CANCELLED,i.SETTLETYPE,
 i.OPERATIONSPOSTING,i.BALANCESHEETPOSTING,COUNT_BIG(*) AS SettlementRows,
 SUM(CONVERT(decimal(38,16),i.COSTAMOUNTADJUSTMENT)) AS AdjustmentAmount,
 SUM(CONVERT(decimal(38,16),i.COSTAMOUNTSETTLED)) AS SettledAmount,
 MIN(i.TRANSDATE) AS FirstDate,MAX(i.TRANSDATE) AS LastDate
FROM dbo.INVENTSETTLEMENT i
WHERE EXISTS(SELECT 1 FROM #Scope s WHERE s.PartitionId=i.PARTITION AND s.Company=i.DATAAREAID)
 AND i.TRANSDATE>=@d1 AND i.TRANSDATE<@d2
GROUP BY i.PARTITION,i.DATAAREAID,i.POSTED,i.CANCELLED,i.SETTLETYPE,i.OPERATIONSPOSTING,i.BALANCESHEETPOSTING
ORDER BY i.PARTITION,i.DATAAREAID,i.POSTED,i.CANCELLED,i.SETTLETYPE OPTION(RECOMPILE);';
        EXEC sys.sp_executesql @Sql,N'@d1 date,@d2 date',@FromDate,@ToDateExclusive;
    END;
END
ELSE SELECT N'15_ACTUAL_STOCK_ORIGIN_USAGE' AS ResultSet,N'NOT_REQUESTED_SET_INCLUDE_STOCK_USAGE_TO_1' AS Status;


CREATE TABLE #EvidenceRequests(PartitionId bigint NOT NULL,LedgerRecId bigint NOT NULL,
 EntryRecId bigint NOT NULL,Reason nvarchar(1000) COLLATE DATABASE_DEFAULT NOT NULL,
 PRIMARY KEY(PartitionId,EntryRecId));
-- Populate this table only in a PRIVATE copy from the prior usage export IDs.
-- REQUESTED_ENTRY_VALUES

DECLARE @MaxLinesPerVoucher int=2000;
CREATE TABLE #EvidenceHeaders(PartitionId bigint,LedgerRecId bigint,EntryRecId bigint,
 Company nvarchar(4) COLLATE DATABASE_DEFAULT,AccountingDate date,JournalCategory int,PostingLayer int,
 SourceCompany nvarchar(4) COLLATE DATABASE_DEFAULT,Voucher nvarchar(100) COLLATE DATABASE_DEFAULT,
 LedgerEntryJournal bigint,JournalNumber nvarchar(100) COLLATE DATABASE_DEFAULT,
 DocumentNumber nvarchar(100) COLLATE DATABASE_DEFAULT,DocumentDate date,
 PRIMARY KEY(PartitionId,EntryRecId));
CREATE TABLE #EvidenceCounts(PartitionId bigint,EntryRecId bigint,LineCount bigint,
 SignedAccountingAmount decimal(38,16),PRIMARY KEY(PartitionId,EntryRecId));

IF @IncludeVoucherExamples=0 OR NOT EXISTS(SELECT 1 FROM #EvidenceRequests)
    SELECT N'16_VOUCHER_REQUEST_STATUS' AS ResultSet,N'No private entry IDs requested or examples disabled' AS Status;
ELSE
BEGIN
    DELETE #Required;
    INSERT #Required VALUES
     (N'GENERALJOURNALENTRY',N'LEDGERENTRYJOURNAL'),(N'GENERALJOURNALENTRY',N'JOURNALNUMBER'),
     (N'GENERALJOURNALENTRY',N'DOCUMENTNUMBER'),(N'GENERALJOURNALENTRY',N'DOCUMENTDATE');
    IF EXISTS(SELECT 1 FROM #Required r WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL)
        SELECT N'16_VOUCHER_MISSING_SCHEMA' AS ResultSet,* FROM #Required r
        WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL;
    ELSE
    BEGIN
        SET @Sql=N'INSERT #EvidenceHeaders
        SELECT e.PARTITION,e.LEDGER,e.RECID,s.Company,e.ACCOUNTINGDATE,e.JOURNALCATEGORY,e.POSTINGLAYER,
         e.SUBLEDGERVOUCHERDATAAREAID,e.SUBLEDGERVOUCHER,e.LEDGERENTRYJOURNAL,e.JOURNALNUMBER,e.DOCUMENTNUMBER,e.DOCUMENTDATE
        FROM #EvidenceRequests r JOIN dbo.GENERALJOURNALENTRY e
         ON e.PARTITION=r.PartitionId AND e.RECID=r.EntryRecId AND e.LEDGER=r.LedgerRecId
        JOIN #Scope s ON s.PartitionId=e.PARTITION AND s.LedgerRecId=e.LEDGER
        WHERE e.ACCOUNTINGDATE>=@d1 AND e.ACCOUNTINGDATE<@d2;';
        EXEC sys.sp_executesql @Sql,N'@d1 date,@d2 date',@FromDate,@ToDateExclusive;
        EXEC sys.sp_executesql N'INSERT #EvidenceCounts
        SELECT h.PartitionId,h.EntryRecId,COUNT_BIG(a.RECID),
         COALESCE(SUM(CONVERT(decimal(38,16),a.ACCOUNTINGCURRENCYAMOUNT)),0)
        FROM #EvidenceHeaders h LEFT JOIN dbo.GENERALJOURNALACCOUNTENTRY a
         ON a.PARTITION=h.PartitionId AND a.GENERALJOURNALENTRY=h.EntryRecId
        GROUP BY h.PartitionId,h.EntryRecId;';
        SELECT N'16_VOUCHER_REQUEST_STATUS' AS ResultSet,r.*,h.Company,h.AccountingDate,h.JournalCategory,
         h.Voucher,c.LineCount,c.SignedAccountingAmount,
         CASE WHEN h.EntryRecId IS NULL THEN N'NOT_FOUND_OR_OUTSIDE_SCOPE'
              WHEN c.LineCount=0 THEN N'NO_ACCOUNT_LINES'
              WHEN c.LineCount>@MaxLinesPerVoucher THEN N'OVERSIZE_HEADER_LINES_NOT_EXPORTED'
              ELSE N'ALL_LINES_EXPORTED' END AS Status
        FROM #EvidenceRequests r LEFT JOIN #EvidenceHeaders h ON h.PartitionId=r.PartitionId AND h.EntryRecId=r.EntryRecId
        LEFT JOIN #EvidenceCounts c ON c.PartitionId=r.PartitionId AND c.EntryRecId=r.EntryRecId
        ORDER BY r.PartitionId,r.LedgerRecId,r.EntryRecId;

        SET @Sql=N'SELECT N''17_VOUCHER_LINES'' AS ResultSet,h.*,r.Reason,
         a.RECID AS AccountEntryRecId,a.POSTINGTYPE,a.MAINACCOUNT,a.LEDGERDIMENSION,
         d.DISPLAYVALUE AS LedgerDimensionDisplay,ma.MAINACCOUNTID,ma.NAME AS MainAccountName,
         a.ISCREDIT,a.ISCORRECTION,a.TRANSACTIONCURRENCYCODE,a.TRANSACTIONCURRENCYAMOUNT,
         a.ACCOUNTINGCURRENCYAMOUNT,a.REPORTINGCURRENCYAMOUNT
        FROM #EvidenceHeaders h JOIN #EvidenceCounts c ON c.PartitionId=h.PartitionId AND c.EntryRecId=h.EntryRecId
        JOIN #EvidenceRequests r ON r.PartitionId=h.PartitionId AND r.EntryRecId=h.EntryRecId
        JOIN dbo.GENERALJOURNALACCOUNTENTRY a ON a.PARTITION=h.PartitionId AND a.GENERALJOURNALENTRY=h.EntryRecId
        LEFT JOIN dbo.DIMENSIONATTRIBUTEVALUECOMBINATION d ON d.PARTITION=a.PARTITION AND d.RECID=a.LEDGERDIMENSION
        LEFT JOIN dbo.MAINACCOUNT ma ON ma.PARTITION=a.PARTITION AND ma.RECID=COALESCE(NULLIF(a.MAINACCOUNT,0),d.MAINACCOUNT)
        WHERE c.LineCount<=@limit ORDER BY h.Company,h.PartitionId,h.AccountingDate,h.EntryRecId,a.RECID;';
        EXEC sys.sp_executesql @Sql,N'@limit int',@MaxLinesPerVoucher;

        DELETE #Required;
        INSERT #Required VALUES
         (N'LEDGERENTRYJOURNAL',N'PARTITION'),(N'LEDGERENTRYJOURNAL',N'RECID'),
         (N'LEDGERENTRYJOURNAL',N'JOURNALNUMBER'),(N'LEDGERENTRYJOURNAL',N'LEDGERJOURNALTABLEDATAAREAID'),
         (N'LEDGERJOURNALTABLE',N'PARTITION'),(N'LEDGERJOURNALTABLE',N'DATAAREAID'),
         (N'LEDGERJOURNALTABLE',N'RECID'),
         (N'LEDGERJOURNALTABLE',N'JOURNALNUM'),(N'LEDGERJOURNALTABLE',N'JOURNALNAME'),
         (N'LEDGERJOURNALTABLE',N'JOURNALTYPE'),(N'LEDGERJOURNALTABLE',N'POSTED');
        IF EXISTS(SELECT 1 FROM #Required r WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL)
            SELECT N'18_JOURNAL_LINK_MISSING_SCHEMA' AS ResultSet,* FROM #Required r
            WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL;
        ELSE
            -- Preserve recorded ownership. A blank owner permits candidate
            -- discovery by partition/exact number, never silent company inference.
            -- Emit every candidate and its count; even one ownerless match remains
            -- unverified until the source context establishes the journal owner.
            EXEC sys.sp_executesql N'SELECT N''18_JOURNAL_SOURCE_LINKS'' AS ResultSet,
             h.Company,h.PartitionId,h.EntryRecId,h.JournalCategory,h.AccountingDate,h.Voucher,h.LedgerEntryJournal,
             h.SourceCompany AS VoucherSourceCompany,
             j.JOURNALNUMBER AS SourceJournalNumber,j.LEDGERJOURNALTABLEDATAAREAID AS SourceJournalCompany,
             t.RECID AS CandidateJournalRecId,t.DATAAREAID AS CandidateSourceCompany,
             candidates.CandidateCount,t.JOURNALNAME,t.JOURNALTYPE,t.POSTED,
             CASE WHEN h.LedgerEntryJournal=0 THEN N''NO_ENTRY_JOURNAL_REFERENCE''
                  WHEN j.RECID IS NULL THEN N''ENTRY_JOURNAL_NOT_FOUND''
                  WHEN NULLIF(LTRIM(RTRIM(j.JOURNALNUMBER)),N'''') IS NULL THEN N''NO_SOURCE_JOURNAL_NUMBER''
                  WHEN candidates.CandidateCount=0 AND NULLIF(LTRIM(RTRIM(j.LEDGERJOURNALTABLEDATAAREAID)),N'''') IS NOT NULL THEN N''EXPLICIT_OWNER_NOT_FOUND''
                  WHEN candidates.CandidateCount=0 THEN N''NO_EXACT_NUMBER_CANDIDATE''
                  WHEN candidates.CandidateCount>1 THEN N''MULTIPLE_EXACT_NUMBER_CANDIDATES''
                  WHEN NULLIF(LTRIM(RTRIM(j.LEDGERJOURNALTABLEDATAAREAID)),N'''') IS NOT NULL THEN N''EXPLICIT_OWNER_MATCH''
                  ELSE N''UNIQUE_NUMBER_CANDIDATE_OWNER_UNVERIFIED'' END AS JournalLinkStatus
            FROM #EvidenceHeaders h LEFT JOIN dbo.LEDGERENTRYJOURNAL j
             ON j.PARTITION=h.PartitionId AND j.RECID=h.LedgerEntryJournal
            OUTER APPLY (SELECT COUNT_BIG(*) AS CandidateCount
             FROM dbo.LEDGERJOURNALTABLE candidate
             WHERE candidate.PARTITION=j.PARTITION AND candidate.JOURNALNUM=j.JOURNALNUMBER
              AND NULLIF(LTRIM(RTRIM(j.JOURNALNUMBER)),N'''') IS NOT NULL
              AND (NULLIF(LTRIM(RTRIM(j.LEDGERJOURNALTABLEDATAAREAID)),N'''') IS NULL
                   OR candidate.DATAAREAID=j.LEDGERJOURNALTABLEDATAAREAID)) candidates
            LEFT JOIN dbo.LEDGERJOURNALTABLE t ON t.PARTITION=j.PARTITION
             AND t.JOURNALNUM=j.JOURNALNUMBER
             AND NULLIF(LTRIM(RTRIM(j.JOURNALNUMBER)),N'''') IS NOT NULL
             AND (NULLIF(LTRIM(RTRIM(j.LEDGERJOURNALTABLEDATAAREAID)),N'''') IS NULL
                  OR t.DATAAREAID=j.LEDGERJOURNALTABLEDATAAREAID)
            ORDER BY h.Company,h.PartitionId,h.EntryRecId,t.DATAAREAID,t.RECID;';
    END;
END;
SELECT N'19_FOLLOWUP_COMPLETION' AS ResultSet,GETUTCDATE() AS CompletedAtUtc,
 (SELECT COUNT(*) FROM #EvidenceRequests) AS RequestedJournalHeaders,
 (SELECT COUNT(*) FROM #EvidenceHeaders) AS MatchedJournalHeaders,
 N'Keep all result sets and Messages. Missing/oversize requests need review. No source-to-voucher parity is claimed by extraction.' AS NextAction;
