import 'package:neuradix_atlas_app/platform/core/mercantis_core.dart';
import 'package:neuradix_atlas_app/manifest/hub_manifest.dart';
import 'package:neuradix_atlas_app/experience/team/team_access.dart';
import 'package:neuradix_atlas_app/team/team_session.dart';

const uiTeamSession = TeamSession(
    baseUrl: 'https://example.invalid',
    companyId: 'company-a',
    companyName: 'Example Trading',
    userId: 'operator-a',
    userToken: 'test-only',
    deviceId: 'device-a',
    deviceToken: 'test-only',
    deviceName: 'Test device');

final uiToday = DateTime(2026, 12, 31);
TeamAccess fullTeamAccess() =>
    TeamAccess.fromMetadata(HubManifest.build().docTypes, {'System Manager'});

/// Synthetic rows passed through the production read model, not painted totals.
class TeamUiBook {
  TeamUiBook({this.currency = 'EUR', this.company = 'company-a'}) {
    add('Company', company,
        {'default_currency': currency, 'company_name': 'Example Trading'});
    add('Account', 'bank', {'account_type': 'Bank'});
    add('Account', 'cash', {'account_type': 'Cash'});
    add('GL Entry', 'gl-opening', {
      'account': 'bank',
      'posting_date': '2026-12-01',
      'currency': currency,
      'debit': 85000,
      'credit': 0,
      'base_debit': 85000,
      'base_credit': 0
    });
    add('GL Entry', 'gl-payment', {
      'account': 'bank',
      'posting_date': '2026-12-30',
      'currency': currency,
      'debit': 0,
      'credit': 749.4,
      'base_debit': 0,
      'base_credit': 749.4
    });
    add(
        'Sales Invoice',
        'INV-0041',
        {
          'posting_date': '2026-12-30',
          'due_date': '2027-01-15',
          'outstanding_amount': 17450,
          'currency': currency
        },
        status: 1);
    add(
        'Purchase Invoice',
        'BILL-0082',
        {
          'posting_date': '2026-12-20',
          'due_date': '2027-01-04',
          'outstanding_amount': 6680,
          'currency': currency
        },
        status: 1);
    add('Sales Invoice', 'INV-DRAFT', {
      'posting_date': '2026-12-31',
      'outstanding_amount': 999999,
      'currency': currency
    });
    add('Purchase Receipt', 'RECEIPT-001', {'posting_date': '2026-12-31'});
    add('Sales Order', 'ORDER-006', {'posting_date': '2026-12-31'});
  }
  final String currency;
  final String company;
  final List<Document> documents = [];
  final List<String> reads = [];
  final List<Set<String>?> readRoles = [];

  void add(String type, String id, Map<String, dynamic> payload,
      {int status = 0, String? scope}) {
    documents.add(Document(
        id: id,
        docType: type,
        company: scope ?? company,
        docStatus: status,
        payload: payload,
        createdAt: uiToday.subtract(const Duration(hours: 2)),
        modifiedAt: uiToday.add(const Duration(hours: 9))));
  }

  Future<List<Document>> list(String type,
      {Map<String, dynamic>? filters,
      String? whereExpression,
      List<({String field, bool ascending})>? sortBy,
      int? limit,
      int? offset,
      Set<String>? userRoles}) async {
    reads.add(type);
    readRoles.add(userRoles);
    final rows = documents.where((d) => d.docType == type).toList();
    return limit == null ? rows : rows.take(limit).toList();
  }
}
