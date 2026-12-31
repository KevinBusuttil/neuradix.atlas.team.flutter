import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:neuradix_atlas_app/edition/atlas_edition.dart';
import 'package:neuradix_atlas_app/experience/team/team_access.dart';
import 'package:neuradix_atlas_app/experience/team/team_dashboard_data.dart';
import 'package:neuradix_atlas_app/experience/team/team_theme.dart';
import 'package:neuradix_atlas_app/navigation/atlas_router.dart';
import 'package:neuradix_atlas_app/navigation/hub_navigation.dart';
import 'package:neuradix_atlas_app/onboarding/business_preset.dart';
import 'package:neuradix_atlas_app/platform/core_ui/mercantis_core_ui.dart';
import 'package:neuradix_atlas_app/settings/hub_settings.dart';
import 'package:neuradix_atlas_app/sync/company_sync.dart';
import 'package:neuradix_atlas_app/team/team_session.dart';
import 'hub_app_harness.dart';
import 'team_ui_fixture.dart';

class FixedTeamSession extends TeamSessionNotifier {
  FixedTeamSession() : super(TeamSessionStore()) {
    state = uiTeamSession;
  }
  void clearForTest() => state = null;
}

class FixedTeamSync extends CompanySyncNotifier {
  @override
  Future<SyncStatus> build() async => SyncStatus(
      deviceId: 'test-device',
      teamCompany: 'Example Trading',
      lastSyncedAt: uiToday.add(const Duration(hours: 9, minutes: 40)));
  void completePull() => state = AsyncData(SyncStatus(
      deviceId: 'test-device',
      teamCompany: 'Example Trading',
      lastSyncedAt: uiToday.add(const Duration(hours: 10))));
}

class TeamUiHost extends ConsumerStatefulWidget {
  const TeamUiHost({super.key, this.location = '/w/home'});
  final String location;
  @override
  ConsumerState<TeamUiHost> createState() => _TeamUiHostState();
}

class _TeamUiHostState extends ConsumerState<TeamUiHost> {
  late GoRouter router;
  @override
  void initState() {
    super.initState();
    wireHubNavigation(ref);
    router = buildAtlasRouter(
        ref.read(appNavigationRegistryProvider), AtlasEdition.team,
        initialLocation: widget.location);
  }

  @override
  void dispose() {
    router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
      theme: TeamTheme.light(),
      darkTheme: TeamTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
      debugShowCheckedModeBanner: false,
      routerConfig: router);
}

Future<ProviderContainer> pumpTeamUi(WidgetTester tester,
    {TeamUiBook? book,
    TeamAccess? access,
    Size size = const Size(1440, 1000),
    double textScale = 1,
    String location = '/w/home',
    Key? boundaryKey,
    List<Override> extra = const []}) async {
  final fixture = book ?? TeamUiBook();
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  tester.platformDispatcher.textScaleFactorTestValue = textScale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(ProviderScope(
      overrides: [
        ...hubTestOverrides(
            const HubSettings().applyingPreset(BusinessPreset.trade),
            edition: AtlasEdition.team),
        teamSessionProvider.overrideWith((ref) => FixedTeamSession()),
        companySyncProvider.overrideWith(FixedTeamSync.new),
        teamAccessProvider
            .overrideWith((ref) async => access ?? fullTeamAccess()),
        teamDashboardRepositoryProvider
            .overrideWith((ref) async => TeamDashboardRepository(fixture.list)),
        teamDashboardNowProvider.overrideWithValue(() => uiToday),
        notificationUnreadForCurrentUserProvider.overrideWith((ref) async => 2),
        ...extra,
      ],
      child: RepaintBoundary(
          key: boundaryKey, child: TeamUiHost(location: location))));
  await tester.pumpAndSettle();
  return ProviderScope.containerOf(tester.element(find.byType(TeamUiHost)));
}
