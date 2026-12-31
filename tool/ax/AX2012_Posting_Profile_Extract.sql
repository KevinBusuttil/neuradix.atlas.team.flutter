/*
Atlas: AX 2012 R3 posting settings and actual usage extraction, version 1.3.
SQL Server 2012 compatible. Run in the AX application database, one session.
Source application tables are SELECT-only; temporary tables live in tempdb.
No NOLOCK/dirty reads. A restored copy or stable reporting replica is preferred.
Read docs/specification/AX2012_DATA_COLLECTION.md before exporting results.

Settings are the CURRENT database snapshot. They do not prove historical setup.
The date interval filters posted GL and optional stock usage, not setup records.
Current InventTrans costs include subsequent adjustments: NOT an as-of valuation.
Numeric enum values are authoritative; labels are from the supplied source
baseline and may need checking if the database runs a different application build.
Output is private business evidence. Do not commit extracted data to GitHub.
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
DECLARE @IncludeStockUsage bit = 0;       -- optional additional InventTrans scan
DECLARE @IncludeVoucherExamples bit = 0;  -- complete GL lines for up to N examples
DECLARE @SampleVoucherLimit int = 30;
DECLARE @MaxSettingsRecordsPerTable int = 5000;

IF @FromDate >= @ToDateExclusive OR @MaxSettingsRecordsPerTable < 1
   OR @SampleVoucherLimit < 1
BEGIN
    RAISERROR('Check the date interval and positive row limits.',16,1);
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
IF OBJECT_ID('tempdb..#Enum') IS NOT NULL DROP TABLE #Enum;
IF OBJECT_ID('tempdb..#Targets') IS NOT NULL DROP TABLE #Targets;
IF OBJECT_ID('tempdb..#Wanted') IS NOT NULL DROP TABLE #Wanted;
IF OBJECT_ID('tempdb..#Status') IS NOT NULL DROP TABLE #Status;
IF OBJECT_ID('tempdb..#Settings') IS NOT NULL DROP TABLE #Settings;
IF OBJECT_ID('tempdb..#Entries') IS NOT NULL DROP TABLE #Entries;
IF OBJECT_ID('tempdb..#Usage') IS NOT NULL DROP TABLE #Usage;
IF OBJECT_ID('tempdb..#Examples') IS NOT NULL DROP TABLE #Examples;
IF OBJECT_ID('tempdb..#SettingDimensions') IS NOT NULL DROP TABLE #SettingDimensions;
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

SELECT N'01_RUN_INFO' AS ResultSet,N'Atlas AX posting extract 1.3' AS ExtractVersion,
 DB_NAME() AS DatabaseName,GETUTCDATE() AS ExtractedAtUtc,
 @FromDate AS FromDateInclusive,@ToDateExclusive AS ToDateExclusive,
 @Company AS RequestedCompany,@Companies AS RequestedCompanies,
 @Partition AS RequestedPartition,@LedgerRecId AS RequestedLedger,
 @IncludeStockUsage AS IncludeStockUsage,@IncludeVoucherExamples AS IncludeVoucherExamples,
 @MaxSettingsRecordsPerTable AS MaxSettingsRecordsPerTable,
 N'Current settings; date-filtered posting activity; no dirty reads; not a historical configuration snapshot' AS EvidenceBasis;
SELECT N'02_LEDGER_SCOPE' AS ResultSet,* FROM #Scope ORDER BY PartitionId,Company,LedgerRecId;

CREATE TABLE #Enum(EnumName nvarchar(60) COLLATE DATABASE_DEFAULT,
 EnumValue int,Symbol nvarchar(100) COLLATE DATABASE_DEFAULT,
 ScopeDecision nvarchar(250) COLLATE DATABASE_DEFAULT,
 PRIMARY KEY(EnumName,EnumValue));
INSERT #Enum VALUES
    (N'LedgerTransType',0,N'None',N'Context qualification required; preserve actual source classification; not a no-GL default'),
    (N'LedgerPostingType',0,N'None',N'Context qualification required; preserve posted history; not a no-GL default'),
    (N'LedgerPostingType',1,N'ExchRateGain',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',2,N'ExchRateLoss',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',3,N'InterCompany',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',4,N'Tax',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',5,N'VATRoundOff',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',6,N'Allocation',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',8,N'Liquidity',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',9,N'MSTDiffSecond',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',11,N'MSTDiff',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',12,N'YearResult',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',13,N'Closing',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',14,N'LedgerJournal',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',15,N'CashDiscount',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',16,N'ConsolidateDiffBalance',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',17,N'PaymentFee',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',18,N'TaxReport',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',19,N'TransferOpeningClosing',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',20,N'Bank',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',23,N'TaxWithhold',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',24,N'ConsolidateDiffProfitLoss',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',25,N'IndirectEstimatedAbsorptionOffset',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',26,N'IndirectAbsorption',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',27,N'IndirectAbsorptionOffset',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',28,N'FreeTextInvoice',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',31,N'CustBalance',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',32,N'CustRevenue',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',33,N'CustInterest',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',34,N'CustCashDisc',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',35,N'CustCollectionLetterFee',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',36,N'CustInterestFee',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',37,N'CustInvoiceDisc',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',38,N'CustPayment',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',39,N'CustReimbursement',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',40,N'CustSettlement',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',41,N'VendBalance',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',42,N'VendPurchLedger',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',43,N'VendOffsetAccount',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',44,N'VendInterest',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',45,N'VendCashDisc',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',46,N'VendPayment',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',47,N'VendInvoiceDisc',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',48,N'VendSettlement',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',50,N'InventIssueFixedAsset',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',51,N'SalesRevenue',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',52,N'SalesConsump',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',53,N'SalesDisc',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',54,N'SalesCash',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',55,N'SalesFreight',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',56,N'SalesFee',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',57,N'SalesPostage',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',58,N'SalesRoundOff',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',59,N'SalesPackingSlip',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',60,N'SalesOffsetAccountPackingSlip',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',61,N'SalesIssue',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',62,N'SalesCommission',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',63,N'SalesOffsetAccountCommission',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',64,N'SalesPckSlipRevenue',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',65,N'SalesPckSlipRevenueOffsetAccount',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',66,N'Rebate',N'Priority business candidate - rebate/credit/AP route; confirm enabled configuration'),
    (N'LedgerPostingType',71,N'PurchConsump',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',72,N'PurchDisc',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',73,N'PurchCash',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',74,N'PurchFreight',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',75,N'PurchFee',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',76,N'PurchPostage',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',77,N'PurchOffsetAccount',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',78,N'PurchaseInvoiceRoundOff',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',79,N'PurchMarkupFreight',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',80,N'PurchMarkupCustoms',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',81,N'PurchMarkupInsurance',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',82,N'PurchPckSlp',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',83,N'PurchOffsetAccountPckSlp',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',84,N'PurchReceipt',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',85,N'PurchStdProfit',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',86,N'PurchStdLoss',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',87,N'PurchStdOffsetAccount',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',91,N'InventReceipt',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',92,N'InventIssue',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',93,N'InventProfit',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',94,N'InventLoss',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',95,N'InventStdProfit',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',96,N'InventStdLoss',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',100,N'APInvoice',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',101,N'Budget',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',105,N'ProdReportFinished',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',106,N'ProdReportFinishedOffsetAccount',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',107,N'ProdIssue',N'Priority business - bounded stock conversion/repacking; wider manufacturing optional'),
    (N'LedgerPostingType',108,N'ProdIssueOffsetAccount',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',109,N'ProdReceipt',N'Priority business - bounded stock conversion/repacking; wider manufacturing optional'),
    (N'LedgerPostingType',110,N'ProdReceiptOffsetAccount',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',111,N'ProdPicklistOffsetAccount',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',112,N'ProdPicklist',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',113,N'ProdWIPValuation',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',114,N'ProdWIPIssue',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',115,N'ProdWrkCtrIssue',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',116,N'ProdScrap',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',117,N'ProdWrkCtrIssueOffsetAccount',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',118,N'ProdScrapOffsetAccount',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',121,N'ProjCost',N'Optional - basic project cost/billing or explicit non-GL record'),
    (N'LedgerPostingType',124,N'ProjOffsetAccountItem',N'Optional - basic project cost/billing or explicit non-GL record'),
    (N'LedgerPostingType',125,N'ProjStatusAccountItem',N'Optional - basic project cost/billing or explicit non-GL record'),
    (N'LedgerPostingType',126,N'ProjTurnover',N'Optional - basic project cost/billing or explicit non-GL record'),
    (N'LedgerPostingType',134,N'ProjNeverLedger',N'Optional - basic project cost/billing or explicit non-GL record'),
    (N'LedgerPostingType',139,N'ProjNoLedger',N'Optional - basic project cost/billing or explicit non-GL record'),
    (N'LedgerPostingType',161,N'FixedAssetsDebit',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',162,N'FixedAssetsCredit',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',201,N'PurchCharge',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',202,N'PurchStockVariation',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',203,N'PurchPckSlpPurchaseOffsetAccount',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',204,N'PurchPckSlpTax',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',205,N'PurchPckSlpPurchase',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',206,N'SalesPackingslipTax',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',210,N'InventStdCostChangeVariance',N'Priority business - bounded standard-cost item/returnable profile'),
    (N'LedgerPostingType',211,N'InventSystemRounding',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',212,N'PurchAdvance',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',213,N'PurchStdCostPurchasePriceVariance',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',214,N'PurchAdvanceApplication',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',216,N'ProdStdCostProductionVariance',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',219,N'InventInterUnitPayable',N'Included - selected stock/interunit profile; central payment settlement deferred'),
    (N'LedgerPostingType',220,N'InventInterUnitReceivable',N'Included - selected stock/interunit profile; central payment settlement deferred'),
    (N'LedgerPostingType',221,N'IndirectEstimatedAbsorption',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',222,N'ProdStdCostLotSizeVariance',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',223,N'ProdStdCostQuantityVariance',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',224,N'ProdStdCostSubstitutionVariance',N'Optional - manufacturing and qualified costing model'),
    (N'LedgerPostingType',225,N'InventStdCostRoundingVariance',N'Priority business - investigate bounded standard-cost settlement role; GL emission unconfirmed'),
    (N'LedgerPostingType',226,N'PurchReceiptFixedAsset',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',235,N'InventStdCostRevaluation',N'Optional - asset or standard-cost model'),
    (N'LedgerPostingType',236,N'PurchExpense',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',237,N'InventMovingAveragePriceDifference',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',238,N'InventMovingAverageCostRevaluation',N'Included - common posting role; exact policy decides actual use'),
    (N'LedgerPostingType',239,N'IntercompanyCost',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',240,N'IntercompanyRevenue',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',249,N'BankStatement',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',88,N'InterunitDebit',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',89,N'InterunitCredit',N'Optional - common business feature; not automatically enabled'),
    (N'LedgerPostingType',159,N'MCRReturns',N'Included - selected ordinary return profile; no retail-module prerequisite'),
    (N'LedgerPostingType',160,N'MCRReturnsConsump',N'Included - selected ordinary return profile; no retail-module prerequisite'),
    (N'LedgerPostingType',164,N'MCRUnderpayWriteOff',N'Optional - retail/POS feature'),
    (N'LedgerTransType',1,N'Transfer',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',2,N'Sales',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',3,N'Purch',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',4,N'Invent',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',5,N'Production',N'Optional - common business module; activate when selected'),
    (N'LedgerTransType',6,N'Project',N'Optional - common business module; activate when selected'),
    (N'LedgerTransType',7,N'Interest',N'Optional - common business module; activate when selected'),
    (N'LedgerTransType',8,N'Cust',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',9,N'ExchAdjustment',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',12,N'FixedAssets',N'Optional - common business module; activate when selected'),
    (N'LedgerTransType',13,N'CollectionLetter',N'Optional - common business module; activate when selected'),
    (N'LedgerTransType',14,N'Vend',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',15,N'Payment',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',16,N'Tax',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',17,N'Bank',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',21,N'Cost',N'Optional - common business module; activate when selected'),
    (N'LedgerTransType',22,N'Work',N'Optional - common business module; activate when selected'),
    (N'LedgerTransType',23,N'Fee',N'Optional - common business module; activate when selected'),
    (N'LedgerTransType',24,N'Settlement',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',25,N'Allocation',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',27,N'CashDiscount',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',28,N'OverUnder',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',29,N'PennyDifference',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',33,N'PurchAdvanceApplication',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',100,N'PdsRebateCreditNote',N'Priority business candidate - rebate/credit/AP route; confirm enabled configuration'),
    (N'LedgerTransType',101,N'PdsRebatePassToAP',N'Priority business - selected rebate-to-payables route'),
    (N'LedgerTransType',35,N'WriteOff',N'Included - common trading/stock/finance profile'),
    (N'LedgerTransType',36,N'GeneralJournal',N'Included - common trading/stock/finance profile'),
    (N'InventTransType',0,N'Sales',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',2,N'Production',N'Optional - common production/project/asset/POS module'),
    (N'InventTransType',3,N'Purch',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',4,N'InventTransaction',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',5,N'InventLossProfit',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',6,N'InventTransfer',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',8,N'ProdLine',N'Optional - common production/project/asset/POS module'),
    (N'InventTransType',9,N'BOMLine',N'Optional - common production/project/asset/POS module'),
    (N'InventTransType',10,N'BOMMain',N'Optional - common production/project/asset/POS module'),
    (N'InventTransType',11,N'WMSOrder',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',12,N'Project',N'Optional - common production/project/asset/POS module'),
    (N'InventTransType',13,N'InventCounting',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',14,N'WMSTransport',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',15,N'QuarantineOrder',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',20,N'Asset',N'Optional - common production/project/asset/POS module'),
    (N'InventTransType',21,N'TransferOrderShip',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',22,N'TransferOrderReceive',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',23,N'TransferOrderScrap',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',24,N'SalesQuotation',N'Included - commercial commitment; no actual stock merely from quotation'),
    (N'InventTransType',25,N'QualityOrder',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',26,N'Blocking',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',150,N'Statement',N'Optional - common production/project/asset/POS module'),
    (N'InventTransType',201,N'WHSWork',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',202,N'WHSQuarantine',N'Included - common stock/warehouse origin; qualify actual event effects'),
    (N'InventTransType',203,N'WHSContainer',N'Included - common stock/warehouse origin; qualify actual event effects');

CREATE TABLE #Targets(Ordinal int PRIMARY KEY,TableName sysname COLLATE DATABASE_DEFAULT,
 ColumnsCsv nvarchar(max) COLLATE DATABASE_DEFAULT);
INSERT #Targets VALUES
    (1,N'INVENTPOSTING',N'INVENTACCOUNTTYPE,ITEMCODE,ITEMRELATION,CUSTVENDCODE,CUSTVENDRELATION,CATEGORYRELATION,COSTCODE,COSTRELATION,LEDGERDIMENSION,TAXGROUPID'),
    (2,N'INVENTMODELGROUP',N'MODELGROUPID,NAME,INVENTMODEL,STOCKEDPRODUCT,INCLPHYSICALVALUEINCOST,NEGATIVEFINANCIAL,NEGATIVEPHYSICAL,POSTONHANDFINANCIAL,POSTONHANDPHYSICAL,POSTPHYSICALPURCHASE,POSTPHYSICALREVENUE,STANDARDCOST,MANDATORYDEDUCT,MANDATORYPICK,MANDATORYRECEIVE,MANDATORYREGISTER,QUARANTINECONTROL'),
    (3,N'INVENTPARAMETERS',N'INVENTADJUSTCORRECTION,POSTPHYSICALTAX,STORNOADJPOSTING,USEADJROUNDINGACCOUNTS,PRODSTANDARDCOSTVARIANCE,COSTBREAKDOWN,ENABLELEDGERACCTSITES'),
    (4,N'SALESPARAMETERS',N'POSTPACKINGSLIP,SETTLEVOUCHER,USESETTLEEXCHRATE,REDUCEINVOICE,REDUCEPACKINGSLIP,SPLITDELIVERYINVOICE,SPLITDELIVERYPACKINGSLIP,SPLITSITEINVOICE,SPLITSITEPACKINGSLIP'),
    (5,N'PURCHPARAMETERS',N'CHECKPACKINGSLIP,DELIVERY2INVOICE,RETURNACTIONDEFAULT'),
    (6,N'CUSTPARAMETERS',N'POSTINGPROFILE,PREPAYMENTPOSTINGPROFILE,AUTOSETTLE,TAXONPREPAYMENT,CASHDISCFORCREDITNOTE,CLEARINGLEDGERDIMENSION,ENABLECANCELPOSTINGPROFILES,ENABLERETURNPOSTINGPROFILES,CREDITMAXCHECK,CREDITLIMIT,CREDITLIMITCHECKFREEINVOICE,CREDITLIMITCHECKSALES,RETURNORDERSREASONREQ,CREDITNOTEREASONREQ,COLLECTIONSWRITEOFFLEDGERJOURNALNAME,COLLECTIONSWRITEOFFSEPARATESALESTAX,USESETTLEMENTPRIORITY,TAMREBATEPOSTING'),
    (7,N'VENDPARAMETERS',N'POSTINGPROFILE,PREPAYMENTPOSTINGPROFILE,ADVANCEPOSTINGPROFILE,POSTPACKINGSLIP,POSTCHARGEACCOUNT,POSTINVOICEMATCHDISCREPANCIES,USEINVOICEMATCHING,AUTOSETTLE,TAXONPREPAYMENT,CASHDISCFORCREDITNOTE,CLEARINGLEDGERDIMENSION,KEEPSALESTAXADJUSTMENTSFORPO,CREDITNOTESETTLEMENTTYPE'),
    (8,N'CUSTLEDGERACCOUNTS',N'POSTINGPROFILE,ACCOUNTCODE,NUM,SUMMARYLEDGERDIMENSION,CLEARINGLEDGERDIMENSION,DEPOSITLEDGERDIMENSION,WRITEOFFLEDGERDIMENSION,VATPREPAYMENTSLEDGERDIMENSION'),
    (9,N'VENDLEDGERACCOUNTS',N'POSTINGPROFILE,ACCOUNTCODE,NUM,SUMMARYLEDGERDIMENSION,CLEARINGLEDGERDIMENSION,PURCHASINGLEDGERDIMENSION,PURCHASINGOFFSETLEDGERDIMENSION,VATPREPAYMENTSLEDGERDIMENSION'),
    (10,N'CUSTLEDGER',N'POSTINGPROFILE,NAME,POSTINGPROFILECLOSE,SETTLEMENT,COLLECTIONLETTER,INTEREST'),
    (11,N'VENDLEDGER',N'POSTINGPROFILE,NAME,POSTINGPROFILECLOSE,SETTLEMENT,CANCEL'),
    (12,N'LEDGERPARAMETERS',N'MAXROUNDINGDIFFERENCEMST,MAXROUNDINGDIFFERENCEMSTSECOND,PERIODCLOSINGPOSTING,YEARCLOSED,ABORTERRORACCOUNT'),
    (13,N'LEDGERJOURNALNAME',N'JOURNALNAME,NAME,JOURNALTYPE,OFFSETACCOUNTTYPE,OFFSETLEDGERDIMENSION,CURRENCYCODE,FIXEDEXCHRATE,FIXEDOFFSETACCOUNT,DEFAULTDIMENSION,NEWVOUCHER,DETAILSUMMARY,VOUCHERALLOCATEDATPOSTING,APPROVEACTIVE,APPROVEGROUPID,WORKFLOWAPPROVAL,LEDGERJOURNALINCLTAX,CURRENTOPERATIONSTAX,LEDGERJOURNALFEEPOSTING'),
    (14,N'CUSTPAYMMODETABLE',N'PAYMMODE,NAME,ACCOUNTTYPE,PAYMENTLEDGERDIMENSION,INTERCOMPANYLEDGERDIMENSION,PAYMJOURNALNAMEID,BANKTRANSTYPE,FURTHERPOSTING,PAYMENTTYPE,PAYMSTATUS,PAYMONINVOICE,PAYMSUMBY'),
    (15,N'VENDPAYMMODETABLE',N'PAYMMODE,NAME,ACCOUNTTYPE,PAYMENTLEDGERDIMENSION,INTERCOMPANYLEDGERDIMENSION,PAYMJOURNALNAMEID,BANKTRANSTYPE,FURTHERPOSTING,PAYMENTTYPE,PAYMSTATUS,PAYMONINVOICE,PAYMSUMBY'),
    (16,N'BANKACCOUNTTABLE',N'ACCOUNTID,CURRENCYCODE,LEDGERDIMENSION,DEFAULTDIMENSION,BANKACCOUNTSTATUS,LEDGERJOURNALNAMEID,CUSTOMERPAYMENTFEELEDGERDIMENSION,INVOICEREMITTANCELEDGERDIMENSION,REMITTANCECOLLECTIONLEDGERDIMENSION,REMITTANCEDISCOUNTLEDGERDIMENSION,BANKRECONCILIATIONENABLED,BANKRECONALLOWEDPENNYDIFFERENCE'),
    (17,N'MARKUPTABLE',N'MARKUPCODE,MODULETYPE,CUSTTYPE,CUSTPOSTING,CUSTOMERLEDGERDIMENSION,VENDTYPE,VENDPOSTING,VENDORLEDGERDIMENSION,TAXITEMGROUP,USEINMATCHING'),
    (18,N'CASHDISC',N'CASHDISCCODE,CASHDISCCODENEXT,DISCMETHOD,NUMOFDAYS,NUMOFMONTHS,PERCENT,PAIDLEDGERDIMENSION,RECEIVEDLEDGERDIMENSION'),
    (19,N'TAXLEDGERACCOUNTGROUP',N'TAXACCOUNTGROUP,NAME,TAXINCOMINGLEDGERDIMENSION,TAXOUTGOINGLEDGERDIMENSION,TAXUSETAXLEDGERDIMENSION,TAXOFFSETUSETAXLEDGERDIMENSION,TAXREPORTLEDGERDIMENSION,TAXUNREALIZEDPAYABLESLEDGERDIMENSION,TAXUNREALIZEDRECEIVABLESLEDGERDIMENSION,CASHDISCOUNTINCOMINGLEDGERDIMENSION,CASHDISCOUNTOUTGOINGLEDGERDIMENSION,PENNYDIFFERENCECUSTOMERLEDGERDIMENSION,PENNYDIFFERENCEVENDORLEDGERDIMENSION'),
    (20,N'TAXTABLE',N'TAXCODE,TAXACCOUNTGROUP,TAXBASE,TAXCALCMETHOD,TAXCURRENCYCODE,TAXINCLUDEINTAX,TAXLIMITBASE,TAXONTAX,TAXPERIOD,TAXPURCHASETAX,TAXROUNDOFF,TAXROUNDOFFTYPE,TAXUNIT,UNREALIZEDTAX,NEGATIVETAX,EXCLUDEFROMINVOICE'),
    (21,N'TAXDATA',N'TAXCODE,TAXFROMDATE,TAXTODATE,TAXVALUE,TAXLIMITMIN,TAXLIMITMAX,VATEXEMPTPCT'),
    (22,N'PDSREBATEPARAMETERS',N'MANUALPAYMPOST,PDSINVOICEJOURNALNAMEID,PDSINVOICEJOURNALPAYMENTTERM,PDSLEDGERACCRUALJOURNALNAMEID'),
    (23,N'PDSREBATEAGREEMENT',N'VALIDFROM,VALIDTO,VALIDATED,ISTAXABLE,LEDGERDIMENSION,OFFSETLEDGERDIMENSION,PDSAPPROVALREQUIRED,PDSCUMULATESALESBY,PDSCUSTREBATECODE,PDSCUSTREBATERELATION,PDSITEMREBATECODE,PDSITEMREBATERELATION,PDSPAYMTTYPE,PDSREBATEPROGRAMTYPE,PDSREBATETYPE,PDSREBATETAKENFROM,PDSREBATEUNIT,PDSUNITTYPE,REBATECALCDATETYPE,REBATECURRENCY,REBATEGENERICCURRENCY,REBATEUOMOPTION,TAMPAYMENTTYPE,TAMVENDPAYTO'),
    (24,N'MAINACCOUNT',N'MAINACCOUNTID,NAME,LEDGERCHARTOFACCOUNTS,TYPE,POSTINGTYPE,CURRENCYCODE,EXCHANGEADJUSTED,MONETARY,OFFSETLEDGERDIMENSION,CLOSING,CLOSETYPE,OPENINGACCOUNT,VALIDATEPOSTING,FINANCIALREPORTINGEXCHANGERATETYPE,FINANCIALREPORTINGTRANSLATIONTYPE');
CREATE TABLE #Wanted(ColumnName sysname COLLATE DATABASE_DEFAULT PRIMARY KEY);
CREATE TABLE #Status(TableName sysname COLLATE DATABASE_DEFAULT,Status nvarchar(60),
 MatchedRecords bigint NULL,ExportedRecords bigint NULL,MissingColumns nvarchar(max) NULL);
CREATE TABLE #Settings(TableName sysname COLLATE DATABASE_DEFAULT,PartitionId bigint,
 Company nvarchar(4) COLLATE DATABASE_DEFAULT NULL,RecordId bigint,
 FieldName sysname COLLATE DATABASE_DEFAULT,FieldValue nvarchar(4000) NULL);

DECLARE @Table sysname,@Csv nvarchar(max),@ObjectId int,@Missing nvarchar(max),
 @Values nvarchar(max),@Predicate nvarchar(max),@CompanyExpr nvarchar(200),
 @Rows bigint,@Chosen bigint,@Xml xml;
DECLARE settings_cursor CURSOR LOCAL FAST_FORWARD FOR
 SELECT TableName,ColumnsCsv FROM #Targets ORDER BY Ordinal;
OPEN settings_cursor;
FETCH NEXT FROM settings_cursor INTO @Table,@Csv;
WHILE @@FETCH_STATUS=0
BEGIN
    DELETE #Wanted;
    SET @ObjectId=OBJECT_ID(N'dbo.'+QUOTENAME(@Table));
    IF @ObjectId IS NULL
        INSERT #Status VALUES(@Table,N'MISSING_TABLE',NULL,NULL,NULL);
    ELSE IF NOT EXISTS(SELECT 1 FROM sys.columns WHERE object_id=@ObjectId AND name=N'PARTITION')
         OR NOT EXISTS(SELECT 1 FROM sys.columns WHERE object_id=@ObjectId AND name=N'RECID')
        INSERT #Status VALUES(@Table,N'MISSING_ID_OR_PARTITION',NULL,NULL,NULL);
    ELSE IF @Table<>N'MAINACCOUNT'
         AND NOT EXISTS(SELECT 1 FROM sys.columns WHERE object_id=@ObjectId AND name=N'DATAAREAID')
        INSERT #Status VALUES(@Table,N'MISSING_COMPANY_SCOPE',NULL,NULL,NULL);
    ELSE
    BEGIN
        SET @Xml=CONVERT(xml,N'<r><c>'+REPLACE(@Csv,N',',N'</c><c>')+N'</c></r>');
        INSERT #Wanted SELECT n.value(N'.',N'nvarchar(128)') FROM @Xml.nodes(N'/r/c') x(n);
        -- Some installations use a physical SQL alias for the AOT Percent field.
        IF @Table=N'CASHDISC'
           AND NOT EXISTS(SELECT 1 FROM sys.columns WHERE object_id=@ObjectId AND name=N'PERCENT')
           AND EXISTS(SELECT 1 FROM sys.columns WHERE object_id=@ObjectId AND name=N'PERCENT_')
        BEGIN
            DELETE #Wanted WHERE ColumnName=N'PERCENT';
            INSERT #Wanted VALUES(N'PERCENT_');
        END;
        -- Discover additional posting-related parameter fields without hardcoding
        -- private extension prefixes. No arbitrary table contents are exported.
        IF @Table LIKE N'%PARAMETERS'
            INSERT #Wanted
            SELECT c.name FROM sys.columns c
            WHERE c.object_id=@ObjectId
             AND (c.name LIKE N'%LEDGERDIMENSION%' OR c.name LIKE N'%POSTINGPROFILE%'
                  OR c.name LIKE N'%JOURNALNAME%' OR c.name LIKE N'%REBATE%'
                  OR c.name LIKE N'%DRIVER%' OR c.name LIKE N'%DEPOSIT%')
             AND c.name NOT LIKE N'%PASSWORD%' AND c.name NOT LIKE N'%SECRET%'
             AND c.name NOT LIKE N'%TOKEN%' AND c.name NOT LIKE N'%BINARY%'
             AND NOT EXISTS(SELECT 1 FROM #Wanted w WHERE w.ColumnName=c.name);
        SELECT @Missing=STUFF((SELECT N','+w.ColumnName FROM #Wanted w
          WHERE NOT EXISTS(SELECT 1 FROM sys.columns c WHERE c.object_id=@ObjectId AND c.name=w.ColumnName)
          ORDER BY w.ColumnName FOR XML PATH(''),TYPE).value('.','nvarchar(max)'),1,1,N'');
        SELECT @Values=STUFF((SELECT N',('+QUOTENAME(c.name,'''')+
          N',CONVERT(nvarchar(4000),t.'+QUOTENAME(c.name)+
          CASE WHEN c.system_type_id IN(40,41,42,43,58,61) THEN N',126' ELSE N'' END+N'))'
          FROM sys.columns c JOIN #Wanted w ON w.ColumnName=c.name
          WHERE c.object_id=@ObjectId AND c.system_type_id NOT IN(34,35,99,165,173,189,240,241)
          ORDER BY c.column_id FOR XML PATH(''),TYPE).value('.','nvarchar(max)'),1,1,N'');
        SET @Predicate=N'EXISTS(SELECT 1 FROM #Scope s WHERE s.PartitionId=t.PARTITION)';
        SET @CompanyExpr=N'CONVERT(nvarchar(4),NULL)';
        IF EXISTS(SELECT 1 FROM sys.columns WHERE object_id=@ObjectId AND name=N'DATAAREAID')
        BEGIN
            SET @CompanyExpr=N'CONVERT(nvarchar(4),t.DATAAREAID)';
            SET @Predicate=N'EXISTS(SELECT 1 FROM #Scope s WHERE s.PartitionId=t.PARTITION AND s.Company=t.DATAAREAID)';
        END;
        IF @Table=N'MAINACCOUNT'
            SET @Predicate=@Predicate+N' AND EXISTS(SELECT 1 FROM #Scope s WHERE s.PartitionId=t.PARTITION AND s.ChartOfAccounts=t.LEDGERCHARTOFACCOUNTS)';
        IF @Values IS NULL OR @Values=N''
            INSERT #Status VALUES(@Table,N'NO_REQUESTED_COLUMNS',NULL,NULL,@Missing);
        ELSE
        BEGIN
            SET @Sql=N'SELECT @n=COUNT_BIG(*) FROM dbo.'+QUOTENAME(@Table)+N' t WHERE '+@Predicate+N';
INSERT #Settings(TableName,PartitionId,Company,RecordId,FieldName,FieldValue)
SELECT @tn,t.PARTITION,'+@CompanyExpr+N',t.RECID,v.FieldName,v.FieldValue
FROM (SELECT TOP (@lim) t.* FROM dbo.'+QUOTENAME(@Table)+N' t WHERE '+@Predicate+
N' ORDER BY t.PARTITION,t.RECID) t
CROSS APPLY (VALUES '+@Values+N') v(FieldName,FieldValue);';
            EXEC sys.sp_executesql @Sql,N'@n bigint OUTPUT,@tn sysname,@lim int',@Rows OUTPUT,@Table,@MaxSettingsRecordsPerTable;
            SET @Chosen=CASE WHEN @Rows>@MaxSettingsRecordsPerTable THEN @MaxSettingsRecordsPerTable ELSE @Rows END;
            INSERT #Status VALUES(@Table,
              CASE WHEN @Rows>@MaxSettingsRecordsPerTable THEN N'TRUNCATED_RECORDS'
                   WHEN NULLIF(@Missing,N'') IS NOT NULL THEN N'EXPORTED_WITH_MISSING_COLUMNS'
                   ELSE N'EXPORTED' END,@Rows,@Chosen,@Missing);
        END;
    END;
    FETCH NEXT FROM settings_cursor INTO @Table,@Csv;
END;
CLOSE settings_cursor;
DEALLOCATE settings_cursor;
SELECT N'03_SETTINGS_STATUS' AS ResultSet,* FROM #Status ORDER BY TableName;
SELECT N'04_POSTING_SETTINGS' AS ResultSet,* FROM #Settings ORDER BY TableName,PartitionId,Company,RecordId,FieldName;

-- Resolve configured ledger-dimension references. Deliberately excludes bank
-- account numbers, IBANs, addresses and contact details from the settings list.
CREATE TABLE #SettingDimensions(PartitionId bigint,DimensionRecId bigint,PRIMARY KEY(PartitionId,DimensionRecId));
INSERT #SettingDimensions
SELECT DISTINCT s.PartitionId,CONVERT(bigint,CASE
 WHEN s.FieldValue NOT LIKE N'%[^0-9]%' AND LEN(s.FieldValue) BETWEEN 1 AND 18
 THEN s.FieldValue ELSE NULL END)
FROM #Settings s
JOIN sys.columns sc ON sc.object_id=OBJECT_ID(N'dbo.'+QUOTENAME(s.TableName))
 AND sc.name=s.FieldName AND sc.system_type_id=127
WHERE s.FieldName LIKE N'%LEDGERDIMENSION%' AND s.FieldValue NOT LIKE N'%[^0-9]%'
 AND LEN(s.FieldValue) BETWEEN 1 AND 18 AND s.FieldValue<>N'0';
EXEC sys.sp_executesql N'SELECT N''05_SETTING_ACCOUNT_MAP'' AS ResultSet,
 d.PartitionId,d.DimensionRecId,v.DISPLAYVALUE,v.MAINACCOUNT AS MainAccountRecId,
 a.MAINACCOUNTID,a.NAME AS MainAccountName
FROM #SettingDimensions d LEFT JOIN dbo.DIMENSIONATTRIBUTEVALUECOMBINATION v
 ON v.PARTITION=d.PartitionId AND v.RECID=d.DimensionRecId
LEFT JOIN dbo.MAINACCOUNT a ON a.PARTITION=v.PARTITION AND a.RECID=v.MAINACCOUNT
ORDER BY d.PartitionId,d.DimensionRecId;';

-- Build a bounded header set once. All actual source categories/posting types
-- are counted, including unmapped/deferred values; no selection hides usage.
CREATE TABLE #Entries(PartitionId bigint,EntryRecId bigint,LedgerRecId bigint,
 AccountingDate date,JournalCategory int,PostingLayer int,
 SubledgerVoucher nvarchar(100),SourceCompany nvarchar(4),
 PRIMARY KEY(PartitionId,EntryRecId));
SET @Sql=N'INSERT #Entries
SELECT e.PARTITION,e.RECID,e.LEDGER,e.ACCOUNTINGDATE,e.JOURNALCATEGORY,e.POSTINGLAYER,
 e.SUBLEDGERVOUCHER,e.SUBLEDGERVOUCHERDATAAREAID
FROM dbo.GENERALJOURNALENTRY e JOIN #Scope s ON s.PartitionId=e.PARTITION AND s.LedgerRecId=e.LEDGER
WHERE e.ACCOUNTINGDATE>=@d1 AND e.ACCOUNTINGDATE<@d2 OPTION(RECOMPILE);';
EXEC sys.sp_executesql @Sql,N'@d1 date,@d2 date',@FromDate,@ToDateExclusive;

CREATE TABLE #Usage(PartitionId bigint,LedgerRecId bigint,AccountingMonth date,
 JournalCategory int,PostingType int,PostingLayer int,MainAccountRecId bigint,
 TransactionCurrency nvarchar(10),IsCredit int,IsCorrection int,
 LineCount bigint,JournalEntryCount bigint,DistinctLedgerDimensions int,
 SignedAccountingAmount decimal(38,16),GrossAccountingMagnitude decimal(38,16),
 SignedTransactionAmount decimal(38,16),SignedReportingAmount decimal(38,16),
 FirstPostingDate date,LastPostingDate date,ExampleEntryRecId bigint);
EXEC sys.sp_executesql N'INSERT #Usage
SELECT e.PartitionId,e.LedgerRecId,DATEFROMPARTS(YEAR(e.AccountingDate),MONTH(e.AccountingDate),1),
 e.JournalCategory,a.POSTINGTYPE,e.PostingLayer,COALESCE(NULLIF(a.MAINACCOUNT,0),d.MAINACCOUNT,0),
 a.TRANSACTIONCURRENCYCODE,a.ISCREDIT,a.ISCORRECTION,
 COUNT_BIG(*),CONVERT(bigint,COUNT(DISTINCT e.EntryRecId)),COUNT(DISTINCT a.LEDGERDIMENSION),
 SUM(CONVERT(decimal(38,16),a.ACCOUNTINGCURRENCYAMOUNT)),
 SUM(ABS(CONVERT(decimal(38,16),a.ACCOUNTINGCURRENCYAMOUNT))),
 SUM(CONVERT(decimal(38,16),a.TRANSACTIONCURRENCYAMOUNT)),
 SUM(CONVERT(decimal(38,16),a.REPORTINGCURRENCYAMOUNT)),
 MIN(e.AccountingDate),MAX(e.AccountingDate),MIN(e.EntryRecId)
FROM #Entries e JOIN dbo.GENERALJOURNALACCOUNTENTRY a
 ON a.PARTITION=e.PartitionId AND a.GENERALJOURNALENTRY=e.EntryRecId
LEFT JOIN dbo.DIMENSIONATTRIBUTEVALUECOMBINATION d
 ON d.PARTITION=a.PARTITION AND d.RECID=a.LEDGERDIMENSION
GROUP BY e.PartitionId,e.LedgerRecId,DATEFROMPARTS(YEAR(e.AccountingDate),MONTH(e.AccountingDate),1),
 e.JournalCategory,a.POSTINGTYPE,e.PostingLayer,COALESCE(NULLIF(a.MAINACCOUNT,0),d.MAINACCOUNT,0),
 a.TRANSACTIONCURRENCYCODE,a.ISCREDIT,a.ISCORRECTION OPTION(RECOMPILE);';

EXEC sys.sp_executesql N'SELECT N''06_ACTUAL_GL_USAGE'' AS ResultSet,
 s.Company,u.*,cat.Symbol AS SourceCategoryFromReference,typ.Symbol AS PostingTypeFromReference,
 COALESCE(typ.ScopeDecision,N''Outside selected common register; review numeric value before deciding scope'') AS ProposedPostingScope,
 ma.MAINACCOUNTID,ma.NAME AS MainAccountName,s.AccountingCurrency,s.ReportingCurrency
FROM #Usage u JOIN #Scope s ON s.PartitionId=u.PartitionId AND s.LedgerRecId=u.LedgerRecId
LEFT JOIN #Enum cat ON cat.EnumName=N''LedgerTransType'' AND cat.EnumValue=u.JournalCategory
LEFT JOIN #Enum typ ON typ.EnumName=N''LedgerPostingType'' AND typ.EnumValue=u.PostingType
LEFT JOIN dbo.MAINACCOUNT ma ON ma.PARTITION=u.PartitionId AND ma.RECID=u.MainAccountRecId
ORDER BY s.Company,u.PartitionId,u.LedgerRecId,u.AccountingMonth,u.JournalCategory,u.PostingType,u.MainAccountRecId,u.TransactionCurrency,u.IsCredit,u.IsCorrection;';

SELECT N'07_USAGE_CONTROL_TOTALS' AS ResultSet,s.PartitionId,s.Company,s.LedgerRecId,
 (SELECT COUNT_BIG(*) FROM #Entries e WHERE e.PartitionId=s.PartitionId AND e.LedgerRecId=s.LedgerRecId) AS JournalEntries,
 COALESCE(SUM(u.LineCount),0) AS AccountLines,
 COALESCE(SUM(u.SignedAccountingAmount),0) AS SignedAccountingAmount,
 COALESCE(SUM(u.GrossAccountingMagnitude),0) AS GrossAccountingMagnitude,
 s.AccountingCurrency,MIN(u.FirstPostingDate) AS FirstPostingDate,MAX(u.LastPostingDate) AS LastPostingDate
FROM #Scope s LEFT JOIN #Usage u ON u.PartitionId=s.PartitionId AND u.LedgerRecId=s.LedgerRecId
GROUP BY s.PartitionId,s.Company,s.LedgerRecId,s.AccountingCurrency
ORDER BY s.PartitionId,s.Company,s.LedgerRecId;

-- Current item/model assignments: master-data scope, not a usage assertion.
IF COL_LENGTH('dbo.INVENTMODELGROUPITEM','ITEMDATAAREAID') IS NOT NULL
 AND COL_LENGTH('dbo.INVENTMODELGROUPITEM','MODELGROUPID') IS NOT NULL
 AND COL_LENGTH('dbo.INVENTMODELGROUPITEM','MODELGROUPDATAAREAID') IS NOT NULL
 AND COL_LENGTH('dbo.INVENTMODELGROUPITEM','PARTITION') IS NOT NULL
EXEC sys.sp_executesql N'SELECT N''08_ITEM_MODEL_ASSIGNMENTS'' AS ResultSet,
 m.PARTITION,m.ITEMDATAAREAID AS Company,m.MODELGROUPDATAAREAID,m.MODELGROUPID,COUNT_BIG(*) AS ItemAssignments
FROM dbo.INVENTMODELGROUPITEM m
WHERE EXISTS(SELECT 1 FROM #Scope s WHERE s.PartitionId=m.PARTITION AND s.Company=m.ITEMDATAAREAID)
GROUP BY m.PARTITION,m.ITEMDATAAREAID,m.MODELGROUPDATAAREAID,m.MODELGROUPID
ORDER BY m.PARTITION,m.ITEMDATAAREAID,m.MODELGROUPID;';
ELSE SELECT N'08_ITEM_MODEL_ASSIGNMENTS' AS ResultSet,N'SKIPPED_MISSING_SCHEMA' AS Status;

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
        SELECT N'09_STOCK_USAGE_MISSING_SCHEMA' AS ResultSet,* FROM #Required r
        WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL;
    ELSE
    BEGIN
        SET @Sql=N'SELECT N''09_ACTUAL_STOCK_ORIGIN_USAGE'' AS ResultSet,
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
        SELECT N'09B_COST_SETTLEMENT_MISSING_SCHEMA' AS ResultSet,* FROM #Required r
        WHERE COL_LENGTH(N'dbo.'+r.TableName,r.ColumnName) IS NULL;
    ELSE
    BEGIN
        SET @Sql=N'SELECT N''09B_DATED_COST_SETTLEMENT_USAGE'' AS ResultSet,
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
ELSE SELECT N'09_ACTUAL_STOCK_ORIGIN_USAGE' AS ResultSet,N'NOT_REQUESTED_SET_INCLUDE_STOCK_USAGE_TO_1' AS Status;

-- Discover extension settings surfaces by business concept, not company prefix.
-- Metadata only: names are private extraction evidence, never product labels.
SELECT N'10_EXTENSION_SCHEMA_CANDIDATES' AS ResultSet,
 SCHEMA_NAME(t.schema_id) AS SchemaName,t.name AS TableName,c.name AS ColumnName,
 TYPE_NAME(c.user_type_id) AS SqlType,c.max_length AS MaxLength,c.precision,c.scale
FROM sys.tables t JOIN sys.columns c ON c.object_id=t.object_id
WHERE t.schema_id=SCHEMA_ID(N'dbo')
 AND (t.name LIKE N'%LOAD%RECON%' OR t.name LIKE N'%RETURN%REASON%'
      OR t.name LIKE N'%REBATE%PARAM%' OR t.name LIKE N'%DEPOSIT%SETUP%'
      OR t.name LIKE N'%COLLECT%PARAM%' OR t.name LIKE N'%REBATE%AGREEMENT%')
ORDER BY t.name,c.column_id;

IF @IncludeVoucherExamples=1
BEGIN
    CREATE TABLE #Examples(PartitionId bigint,EntryRecId bigint,PRIMARY KEY(PartitionId,EntryRecId));
    -- One available header per company/category/type, deduplicated then capped.
    INSERT #Examples
    SELECT TOP (@SampleVoucherLimit) x.PartitionId,x.EntryRecId FROM
    (SELECT DISTINCT PartitionId,MIN(ExampleEntryRecId) AS EntryRecId
     FROM #Usage GROUP BY PartitionId,LedgerRecId,JournalCategory,PostingType) x
    ORDER BY x.PartitionId,x.EntryRecId;
    EXEC sys.sp_executesql N'SELECT N''11_EXAMPLE_VOUCHER_LINES'' AS ResultSet,
 s.Company,e.PartitionId,e.LedgerRecId,e.EntryRecId,e.AccountingDate,e.JournalCategory,e.PostingLayer,
 e.SourceCompany,e.SubledgerVoucher,a.RECID AS AccountEntryRecId,a.POSTINGTYPE,
 a.MAINACCOUNT,a.LEDGERDIMENSION,d.DISPLAYVALUE AS LedgerDimensionDisplay,
 a.ISCREDIT,a.ISCORRECTION,a.TRANSACTIONCURRENCYCODE,a.TRANSACTIONCURRENCYAMOUNT,
 a.ACCOUNTINGCURRENCYAMOUNT,a.REPORTINGCURRENCYAMOUNT
FROM #Examples x JOIN #Entries e ON e.PartitionId=x.PartitionId AND e.EntryRecId=x.EntryRecId
JOIN #Scope s ON s.PartitionId=e.PartitionId AND s.LedgerRecId=e.LedgerRecId
JOIN dbo.GENERALJOURNALACCOUNTENTRY a ON a.PARTITION=e.PartitionId AND a.GENERALJOURNALENTRY=e.EntryRecId
LEFT JOIN dbo.DIMENSIONATTRIBUTEVALUECOMBINATION d ON d.PARTITION=a.PARTITION AND d.RECID=a.LEDGERDIMENSION
ORDER BY s.Company,e.PartitionId,e.AccountingDate,e.EntryRecId,a.RECID;';
END
ELSE SELECT N'11_EXAMPLE_VOUCHER_LINES' AS ResultSet,N'NOT_REQUESTED_SET_INCLUDE_VOUCHER_EXAMPLES_TO_1' AS Status;

SELECT N'12_EXTRACT_COMPLETION' AS ResultSet,GETUTCDATE() AS CompletedAtUtc,
 (SELECT COUNT(*) FROM #Status WHERE Status<>N'EXPORTED') AS SettingsTablesNeedingReview,
 N'Keep all numbered result sets and Messages. Missing/truncated output is not evidence that a posting path is unused.' AS NextAction;
