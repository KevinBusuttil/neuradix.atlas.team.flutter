import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:neuradix_atlas_app/edition/edition_posting_guard.dart';
import 'package:neuradix_atlas_app/platform/core/mercantis_core.dart';
import 'package:neuradix_atlas_app/ledger/hub_interceptors.dart';
import 'package:neuradix_atlas_app/payments/pos_checkout.dart';
import 'package:neuradix_atlas_app/team/team_posting_guard.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import '../support/books_harness.dart';

void main() {
  sqfliteFfiInit();
  late Directory root;
  late BooksHarness h;
  late String company;
  var teamEdition = false;
  var connected = false;
  setUp(() async {
    teamEdition = false;
    connected = false;
    root = await Directory.systemTemp.createTemp('atlas-edition');
    h = await BooksHarness.open('${root.path}/books.db', interceptors: [
      EditionPostingGuard(
          requiresTeam: () => teamEdition, hasSession: () => connected),
      TeamPostingAuthorityGuard(() => connected),
      ...hubInterceptors,
    ]);
    company =
        (await h.engine.list('Company', userRoles: systemRoles)).single.id;
    await h.save(Document(id: 'SERVICE', docType: 'Item', payload: {
      'item_code': 'SERVICE',
      'item_name': 'Service',
      'item_type': 'Service',
      'stock_uom': 'Nos',
    }));
    await h.save(Document(id: 'CUSTOMER', docType: 'Customer', payload: {
      'customer_name': 'Example customer',
      'customer_type': 'Company',
    }));
  });
  tearDown(() async {
    await h.close();
    await root.delete(recursive: true);
  });
  Document invoice() =>
      Document(id: '', docType: 'Sales Invoice', company: company, payload: {
        'customer': 'CUSTOMER',
        'posting_date': isoToday(),
        'due_date': isoToday()
      })
        ..children['items'] = [
          itemLine('Sales Invoice', {'item': 'SERVICE', 'qty': 1, 'rate': 25})
        ];

  test('Solo posts offline with balanced accounts', () async {
    final posted = await h.saveAndSubmit(invoice());
    expect(posted.docStatus, 1);
    expect(await h.trialBalanceDifference(), 0);
    expect(await h.rowCount('GL Entry'), greaterThan(0));
  });
  test('Team without a session keeps invoices as drafts and creates no ledger',
      () async {
    teamEdition = true;
    final draft = await h.save(invoice());
    await expectLater(h.submit(draft), throwsA(isA<DocumentEngineError>()));
    expect((await h.engine.fetch('Sales Invoice', draft.id))!.docStatus, 0);
    expect(await h.rowCount('GL Entry'), 0);
  });
  test('Team with a session still uses existing server posting authority',
      () async {
    teamEdition = true;
    connected = true;
    final draft = await h.save(invoice());
    await expectLater(
        h.submit(draft),
        throwsA(isA<DocumentEngineError>().having(
            (e) => e.validationErrors.map((v) => v.message).join(' '),
            'message',
            contains('Team server'))));
    expect(await h.rowCount('GL Entry'), 0);
  });
  test('disconnecting Team cannot enable local reversal of a posted document',
      () async {
    final posted = await h.saveAndSubmit(invoice());
    final rows = await h.rowCount('GL Entry');
    teamEdition = true;
    await expectLater(h.engine.cancel(posted, systemRoles),
        throwsA(isA<DocumentEngineError>()));
    expect((await h.engine.fetch('Sales Invoice', posted.id))!.docStatus, 1);
    expect(await h.rowCount('GL Entry'), rows);
  });

  Document tillSale() => PosCheckout.buildPosInvoice(
        postingDate: isoToday(),
        company: company,
        tillSeries: 'TILL-ONE',
        lines: const [PosCartLine(item: 'SERVICE', qty: 1, rate: 10)],
        tenders: const [PosTender(type: 'Cash', amount: 10)],
      );

  test('configured Team retains offline POS posting with its own till series',
      () async {
    teamEdition = true;
    connected = true; // Persisted session; no server or network is used here.
    final posted = await h.saveAndSubmit(tillSale());
    expect(posted.docStatus, 1);
    expect(await h.rowCount('GL Entry'), greaterThan(0));
    expect(await h.trialBalanceDifference(), 0);
  });

  test('unconfigured Team cannot use the POS exception without a session',
      () async {
    teamEdition = true;
    final draft = await h.save(tillSale());
    await expectLater(h.submit(draft), throwsA(isA<DocumentEngineError>()));
    expect(await h.rowCount('GL Entry'), 0);
  });
}
