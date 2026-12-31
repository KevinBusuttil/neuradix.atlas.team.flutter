import 'package:go_router/go_router.dart';
import '../edition/atlas_edition.dart';
import '../experience/team/team_dashboard.dart';
import '../experience/team/team_shell.dart';
import '../platform/core_ui/mercantis_core_ui.dart';

/// Both editions keep one route/feature-gate contract. Only Team opts into the
/// new shell and C02 overview; all existing list, form and custom routes remain.
GoRouter buildAtlasRouter(
        AppNavigationRegistry navigation, AtlasEdition edition,
        {String? initialLocation}) =>
    navigation.buildRouter(
      initialLocation: initialLocation,
      brandLabel: edition.title,
      brandMark: 'N',
      notificationsLocation: '/w/home/notifications',
      shellBuilder: edition == AtlasEdition.team
          ? (_, state, child) =>
              TeamShell(location: state.uri.toString(), child: child)
          : null,
      workspaceBuilder: edition == AtlasEdition.team
          ? (_, workspace) => workspace.id == 'home'
              ? const TeamDashboard()
              : WorkspaceView(descriptor: workspace)
          : null,
    );
