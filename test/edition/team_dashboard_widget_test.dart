import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:neuradix_atlas_app/experience/team/team_access.dart';
import 'package:neuradix_atlas_app/experience/team/team_dashboard.dart';
import 'package:neuradix_atlas_app/experience/team/team_dashboard_data.dart';
import 'package:neuradix_atlas_app/experience/team/team_shell.dart';
import 'package:neuradix_atlas_app/platform/core/mercantis_core.dart';
import 'package:neuradix_atlas_app/platform/core_ui/mercantis_core_ui.dart';
import 'package:neuradix_atlas_app/sync/company_sync.dart';
import 'package:neuradix_atlas_app/team/team_session.dart';
import '../support/team_ui_fixture.dart';
import '../support/team_ui_harness.dart';
import '../support/screenshot_fonts.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));
  Finder inBar(String label) => find.descendant(
      of: find.byType(NavigationBar), matching: find.text(label));

  testWidgets(
      'production router mounts Team shell, real cache amounts and truthful queues',
      (tester) async {
    await pumpTeamUi(tester);
    expect(find.byType(TeamShell), findsOneWidget);
    expect(find.byType(TeamDashboard), findsOneWidget);
    expect(find.text('EUR 84,250.60'), findsOneWidget);
    expect(find.text('EUR 17,450.00'), findsOneWidget);
    expect(find.text('EUR 6,680.00'), findsOneWidget);
    expect(find.textContaining('Last sync'), findsOneWidget);
    expect(find.text('Approvals waiting'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  for (final (label, size, scale) in [
    ('small phone', const Size(360, 800), 1.0),
    ('phone large text', const Size(390, 844), 2.0),
    ('tablet', const Size(768, 1024), 1.0),
    ('tablet large text', const Size(1024, 900), 2.0),
    ('desktop', const Size(1440, 1000), 1.0),
  ]) {
    testWidgets('$label light and dark render without clipping',
        (tester) async {
      final container = await pumpTeamUi(tester, size: size, textScale: scale);
      expect(tester.takeException(), isNull);
      await container.read(themeModeProvider.notifier).setMode(ThemeMode.dark);
      await tester.pumpAndSettle();
      expect(find.text('EUR 84,250.60'), findsOneWidget);
      expect(Theme.of(tester.element(find.byType(TeamDashboard))).brightness,
          Brightness.dark);
      expect(tester.takeException(), isNull);
      await tester.drag(
          find.byType(SingleChildScrollView).first, const Offset(0, -1800));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('phone More keeps purchases, reports and settings reachable',
      (tester) async {
    await pumpTeamUi(tester, size: const Size(390, 844));
    await tester.tap(inBar('More'));
    await tester.pumpAndSettle();
    expect(
        find.descendant(
            of: find.byType(BottomSheet), matching: find.text('Purchases')),
        findsOneWidget);
    await tester.tap(find.descendant(
        of: find.byType(BottomSheet), matching: find.text('Purchases')));
    await tester.pumpAndSettle();
    final router = GoRouter.of(tester.element(find.byType(TeamShell)));
    expect(router.routeInformationProvider.value.uri.path, '/w/purchasing');
    expect(find.byType(BottomSheet), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'navigation, quick action and search shortcut use the existing router',
      (tester) async {
    await pumpTeamUi(tester);
    await tester.tap(find.text('Create invoice'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    final router = GoRouter.of(tester.element(find.byType(TeamShell)));
    expect(router.routeInformationProvider.value.uri.pathSegments,
        ['form', 'Sales Invoice', 'new']);
    // The form still uses the existing metadata engine; return before exercising posting.
    router.go('/w/home');
    await tester.pumpAndSettle();
    await tester.sendKeyDownEvent(LogicalKeyboardKey.controlLeft);
    await tester.sendKeyEvent(LogicalKeyboardKey.keyK);
    await tester.sendKeyUpEvent(LogicalKeyboardKey.controlLeft);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.byType(Dialog), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'warehouse permissions hide finance and money actions even in Team',
      (tester) async {
    final full = fullTeamAccess();
    final book = TeamUiBook();
    await pumpTeamUi(tester,
        book: book,
        access: TeamAccess(operations: {
          'Company': {'read'},
          'Purchase Receipt': {'read', 'create'},
          'Stock Entry': {'read', 'create'},
        }, fields: full.fields));
    expect(find.text('Cash across accounts'), findsNothing);
    expect(find.text('Money & finance'), findsNothing);
    expect(find.text('Create invoice'), findsNothing);
    expect(find.text('Receive goods'), findsOneWidget);
    expect(find.text('Your work, at a glance'), findsOneWidget);
    expect(book.reads, isNot(contains('GL Entry')));
    expect(tester.takeException(), isNull);
  });

  testWidgets('loading and retry never turn failed data into zero balances',
      (tester) async {
    final pending = Completer<TeamDashboardData>();
    var attempts = 0;
    // First pump without settle: the loading animation is intentionally active.
    tester.view.physicalSize = const Size(1440, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final future = pending.future;
    await tester.pumpWidget(ProviderScope(overrides: [
      teamAccessProvider.overrideWith((ref) async => fullTeamAccess()),
      teamDashboardProvider.overrideWith((ref) {
        attempts++;
        return attempts == 1
            ? future
            : Future.value(TeamDashboardData(asOf: uiToday));
      }),
      companySyncProvider.overrideWith(FixedTeamSync.new),
    ], child: const MaterialApp(home: Scaffold(body: TeamDashboard()))));
    await tester.pump();
    await tester.pump();
    expect(find.text('Loading your overview…'), findsOneWidget);
    pending.completeError(StateError('simulated read failure'));
    await tester.pumpAndSettle();
    expect(find.text('Overview could not be loaded'), findsOneWidget);
    expect(find.textContaining('EUR 0'), findsNothing);
    await tester.tap(find.text('Retry overview'));
    await tester.pumpAndSettle();
    expect(find.text('Your work, at a glance'), findsOneWidget);
    expect(attempts, 2);
  });

  testWidgets('local events and completed sync refresh the cached read model',
      (tester) async {
    final book = TeamUiBook();
    final container = await pumpTeamUi(tester, book: book);
    book.documents.firstWhere((d) => d.id == 'INV-0041')['outstanding_amount'] =
        15000;
    await container.read(eventEmitterProvider).publish(DocumentSavedEvent(
        document: book.documents.first,
        docType: 'Sales Invoice',
        userId: 'operator-a'));
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pumpAndSettle();
    expect(find.text('EUR 15,000.00'), findsOneWidget);
    book.documents.firstWhere((d) => d.id == 'INV-0041')['outstanding_amount'] =
        12000;
    (container.read(companySyncProvider.notifier) as FixedTeamSync)
        .completePull();
    await tester.pumpAndSettle();
    expect(find.text('EUR 12,000.00'), findsOneWidget);
    (container.read(teamSessionProvider.notifier) as FixedTeamSession)
        .clearForTest();
    await tester.pumpAndSettle();
    expect(find.text('EUR 12,000.00'), findsNothing);
    expect(find.textContaining('Connect this device'), findsOneWidget);
  });

  testWidgets('phone controls expose labels and sufficient tap targets',
      (tester) async {
    final handle = tester.ensureSemantics();
    await pumpTeamUi(tester, size: const Size(390, 844));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    handle.dispose();
  });

  testWidgets('appearance menu applies and persists selection', (tester) async {
    await pumpTeamUi(tester);
    await tester.tap(find.byTooltip('Appearance'));
    await tester.pumpAndSettle();
    await tester.tap(find.byWidgetPredicate((w) =>
        w is CheckedPopupMenuItem<ThemeMode> && w.value == ThemeMode.dark));
    await tester.pumpAndSettle();
    expect(Theme.of(tester.element(find.byType(TeamDashboard))).brightness,
        Brightness.dark);
    expect((await SharedPreferences.getInstance()).getString('core.theme_mode'),
        'dark');
  });

  // Optional local evidence, never a separate hosted job or a golden baseline.
  testWidgets('capture implemented dashboard using bundled fonts',
      (tester) async {
    final out = Platform.environment['ATLAS_UI_CAPTURE_DIR'];
    if (out == null) return;
    await tester.runAsync(() async {
      await loadScreenshotFonts();
      final loader = FontLoader('DM Sans');
      for (final file in ['DMSans_400Regular.ttf', 'DMSans_700Bold.ttf']) {
        loader.addFont(Future.value(ByteData.sublistView(
            File('assets/fonts/$file').readAsBytesSync())));
      }
      await loader.load();
      Directory(out).createSync(recursive: true);
    });
    final key = GlobalKey();
    final container = await pumpTeamUi(tester,
        boundaryKey: key, size: const Size(1440, 1200));
    for (final (name, mode, size) in [
      ('desktop-light', ThemeMode.light, const Size(1440, 1200)),
      ('desktop-dark', ThemeMode.dark, const Size(1440, 1200)),
      ('phone-light', ThemeMode.light, const Size(390, 844)),
    ]) {
      tester.view.physicalSize = size;
      await container.read(themeModeProvider.notifier).setMode(mode);
      await tester.pumpAndSettle();
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      await tester.runAsync(() async {
        final image = await boundary.toImage();
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        File('$out/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
        image.dispose();
      });
      expect(tester.takeException(), isNull);
    }
  });
}
