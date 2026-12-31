import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:neuradix_atlas_app/experience/team/team_access.dart';
import 'package:neuradix_atlas_app/experience/team/team_dashboard_data.dart';
import 'package:neuradix_atlas_app/experience/team/team_navigation.dart';
import 'package:neuradix_atlas_app/platform/core/mercantis_core.dart';
import '../support/team_ui_fixture.dart';

void main() {
  Future<TeamDashboardData> load(TeamUiBook book, {TeamAccess? access}) =>
      TeamDashboardRepository(book.list).load(
          access: access ?? fullTeamAccess(),
          session: uiTeamSession,
          roles: const {'System Manager'},
          now: uiToday);

  test(
      'cash uses base amounts; receivables and bills use posted current balances',
      () async {
    final book = TeamUiBook();
    book.add('GL Entry', 'fx', {
      'account': 'bank',
      'posting_date': '2026-12-31',
      'currency': 'USD',
      'debit': 100,
      'credit': 0,
      'base_debit': 90,
      'base_credit': 0
    });
    book.add('GL Entry', 'future', {
      'account': 'bank',
      'posting_date': '2027-01-01',
      'currency': 'EUR',
      'debit': 999,
      'credit': 0
    });
    book.add(
        'Sales Invoice',
        'cancelled',
        {
          'posting_date': '2026-12-31',
          'outstanding_amount': 4000,
          'currency': 'EUR'
        },
        status: 2);
    book.add(
        'Sales Invoice',
        'credit',
        {
          'posting_date': '2026-12-31',
          'outstanding_amount': -50,
          'currency': 'EUR'
        },
        status: 1);
    book.add(
        'Purchase Invoice',
        'later',
        {
          'posting_date': '2026-12-31',
          'due_date': '2027-02-01',
          'outstanding_amount': 900,
          'currency': 'EUR'
        },
        status: 1);
    final result = await load(book);
    expect(result.cash!.amounts['EUR'], closeTo(84340.6, .0001));
    expect(result.receivables!.amounts, {'EUR': 17400});
    expect(result.billsDue!.amounts, {'EUR': 6680});
    expect(result.drafts['Sales Invoice'], 1);
    expect(result.recent.every((r) => r.route.startsWith('/form/')), isTrue);
    expect(book.readRoles.every((r) => r!.contains('System Manager')), isTrue);
  });

  test(
      'two company profiles retain their currencies and foreign balances stay separate',
      () async {
    final eur = TeamUiBook();
    eur.add(
        'Sales Invoice',
        'usd-sale',
        {
          'posting_date': '2026-12-31',
          'currency': 'USD',
          'outstanding_amount': 200
        },
        status: 1);
    eur.add(
        'Sales Invoice',
        'other-business',
        {
          'posting_date': '2026-12-31',
          'currency': 'EUR',
          'outstanding_amount': 9999
        },
        status: 1,
        scope: 'different-company');
    expect((await load(eur)).receivables!.amounts, {'EUR': 17450, 'USD': 200});
    final sterling = TeamUiBook(currency: 'GBP', company: 'local-book-b');
    final result = await load(sterling);
    expect(result.cash!.amounts.keys, ['GBP']);
    expect(result.receivables!.amounts, {'GBP': 17450});
  });

  test('unavailable base FX does not display a partial or mislabelled cash sum',
      () async {
    final book = TeamUiBook();
    book.add('GL Entry', 'no-base-fx', {
      'account': 'bank',
      'posting_date': '2026-12-31',
      'currency': 'USD',
      'debit': 100,
      'credit': 0
    });
    final result = await load(book);
    expect(result.cash!.amounts, isEmpty);
    expect(result.cash!.problem, contains('base-currency'));
  });

  test('restricted users do not query financial documents or get money actions',
      () async {
    final full = fullTeamAccess();
    final stockAccess = TeamAccess(operations: {
      'Company': {'read'},
      'Purchase Receipt': {'read', 'create'},
      'Stock Entry': {'read', 'create'},
    }, fields: full.fields);
    final book = TeamUiBook();
    final result = await load(book, access: stockAccess);
    expect(result.cash, isNull);
    expect(result.receivables, isNull);
    expect(result.billsDue, isNull);
    expect(book.reads.toSet(), {'Company', 'Purchase Receipt', 'Stock Entry'});
    expect(teamQuickActions(stockAccess, stock: true).map((a) => a.label),
        ['Receive goods', 'Move stock']);
  });

  test(
      'field-level denial suppresses a total even when the document is readable',
      () async {
    final full = fullTeamAccess();
    final access = TeamAccess(operations: full.operations, fields: {
      ...full.fields,
      'Sales Invoice': {...full.fields['Sales Invoice']!}
        ..remove('outstanding_amount'),
    });
    expect((await load(TeamUiBook(), access: access)).receivables, isNull);
    const type = DocType(
        id: 'Private Amount',
        name: 'Private Amount',
        module: 'test',
        permissions: [
          PermissionRule(role: 'Operator', read: true)
        ],
        fields: [
          FieldDefinition(
              key: 'amount',
              label: 'Amount',
              type: FieldType.currency,
              permissions: FieldPermission(readRoles: ['Finance']))
        ]);
    final resolved = TeamAccess.fromMetadata([type], {'Operator'});
    expect(resolved.read('Private Amount'), isTrue);
    expect(resolved.readFields('Private Amount', ['amount']), isFalse);
  });

  test('fresh book shows real zeroes; missing context never combines companies',
      () async {
    final book = TeamUiBook()
      ..documents
          .removeWhere((d) => !['Company', 'Account'].contains(d.docType));
    final result = await load(book);
    expect(result.cash!.amounts, {'EUR': 0});
    expect(result.drafts.values.every((v) => v == 0), isTrue);
    expect(result.recent, isEmpty);
    book.documents.first.id = 'ambiguous-a';
    book.add('Company', 'ambiguous-b', {'default_currency': 'USD'});
    expect((await load(book)).problem, contains('ambiguous'));
    book.reads.clear();
    final disconnected = await TeamDashboardRepository(book.list)
        .load(access: fullTeamAccess(), session: null, roles: {}, now: uiToday);
    expect(disconnected.cash, isNull);
    expect(book.reads, isEmpty);
  });

  test('encoded form/list links keep the right navigation selected', () {
    const sales = TeamDestination(
        id: 'sales',
        label: 'Sales',
        icon: Icons.receipt_long_outlined,
        location: '/w/sales_fulfilment',
        docTypes: {'Sales Invoice'});
    expect(sales.matches('/form/Sales%20Invoice/new'), isTrue);
    expect(sales.matches('/list/Sales%20Invoice?selected=one'), isTrue);
    expect(sales.matches('/w/sales_fulfilment/customer-account'), isTrue);
    expect(sales.matches('/w/sales_fulfilment_extra'), isFalse);
    expect(sales.matches('/form/Purchase%20Invoice/new'), isFalse);
  });
}
