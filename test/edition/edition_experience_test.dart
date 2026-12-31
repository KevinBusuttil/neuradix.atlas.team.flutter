import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:neuradix_atlas_app/edition/atlas_edition.dart';
import 'package:neuradix_atlas_app/navigation/hub_shell.dart';
import 'package:neuradix_atlas_app/navigation/hub_surface.dart';
import 'package:neuradix_atlas_app/onboarding/business_preset.dart';
import 'package:neuradix_atlas_app/screens/accountant_export_screen.dart';
import 'package:neuradix_atlas_app/screens/onboarding_screen.dart';
import 'package:neuradix_atlas_app/settings/hub_settings.dart';
import 'package:neuradix_atlas_app/workspaces/hub_workspaces.dart';
import '../support/hub_app_harness.dart';

void main() {
  final owner = const HubSettings().applyingPreset(BusinessPreset.services);
  final accountant = owner.withUserMode(HubUserMode.accountant);

  test(
      'Solo owner has everyday actions and accountant handover without journals',
      () {
    final home = hubWorkspaces(HubSurface(owner)).first;
    expect(home.label, 'Today');
    expect(home.quickActions.map((a) => a.id), contains('accountant_reports'));
    expect(home.quickActions.map((a) => a.docType),
        isNot(contains('Journal Entry')));
    expect(
        home.quickActions.map((a) => a.id), isNot(contains('setup_checklist')));
  });

  test('Team has a distinct overview and finance navigation', () {
    final surface =
        HubSurface(accountant, edition: AtlasEdition.team, teamConnected: true);
    final home = hubWorkspaces(surface).first;
    expect(home.label, 'Business overview');
    expect(home.quickActions.map((a) => a.id),
        containsAll(['team_reports', 'team_ledger', 'team_approvals']));
    expect(hubPhoneDestinations(surface).map((d) => d.label),
        ['Overview', 'Sales', 'Finance', 'Reports']);
  });

  test('Team operational view keeps advanced accounting optional', () {
    final home =
        hubWorkspaces(HubSurface(owner, edition: AtlasEdition.team)).first;
    expect(home.quickActions.map((a) => a.id), isNot(contains('team_ledger')));
    expect(home.quickActions.map((a) => a.id), contains('team_reports'));
  });

  testWidgets(
      'Solo setup explains business tasks without requiring finance terms',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(
        child:
            MaterialApp(home: OnboardingScreen(edition: AtlasEdition.solo))));
    expect(find.text('Set up Neuradix Atlas Solo'), findsOneWidget);
    expect(find.textContaining('create invoices'), findsOneWidget);
    expect(find.textContaining('chart of accounts'), findsNothing);
    expect(find.textContaining('fiscal year'), findsNothing);
    expect(find.text('Join an Atlas Team company instead'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Team setup explains the server relationship', (tester) async {
    await tester.pumpWidget(const ProviderScope(
        child:
            MaterialApp(home: OnboardingScreen(edition: AtlasEdition.team))));
    expect(find.text('Set up Neuradix Atlas Team'), findsOneWidget);
    expect(find.textContaining('Atlas Team server'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Solo reports are preselected with an explicit reporting basis',
      (tester) async {
    await tester.pumpWidget(const ProviderScope(
        child: MaterialApp(home: AccountantExportScreen(simple: true))));
    expect(find.text('Reports for my accountant'), findsOneWidget);
    expect(find.text('All standard reports selected'), findsOneWidget);
    expect(find.text('General Ledger (journal lines)'), findsNothing);
    expect(find.textContaining('current records, not this date range'),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Team renders the production overview and finance tab',
      (tester) async {
    await pumpHub(tester, settings: accountant, edition: AtlasEdition.team);
    expect(find.text('Business overview'), findsWidgets);
    await tester.scrollUntilVisible(find.text('General ledger'), 400,
        scrollable: find.byType(Scrollable).first);
    expect(find.text('General ledger'), findsWidgets);
    expect(
        find.descendant(
            of: find.byType(NavigationBar), matching: find.text('Finance')),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
