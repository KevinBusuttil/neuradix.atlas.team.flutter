import 'package:flutter/material.dart';
import '../../platform/core_ui/mercantis_core_ui.dart';
import '../../navigation/hub_surface.dart';
import '../../workspaces/home_workspace.dart';

/// Team's business overview retains role/view-sensitive finance detail and
/// operational workspaces. Presentation never grants a posting permission.
WorkspaceDescriptor teamHomeWorkspace(HubSurface surface) {
  final original = homeWorkspace(surface);
  return WorkspaceDescriptor(
    id: 'home',
    label: 'Business overview',
    shortLabel: 'Overview',
    icon: Icons.business_outlined,
    selectedIcon: Icons.business,
    subtitle: 'Operations, financial performance and work awaiting action',
    accentColor: original.accentColor,
    order: 0,
    dashboardCards: original.dashboardCards,
    quickActions: [
      ...original.quickActions
          .where((a) => !const {'setup_checklist', 'recents'}.contains(a.id)),
      const QuickAction(
        id: 'team_reports',
        label: 'Financial reports',
        icon: Icons.assessment_outlined,
        routeName: '/w/reports/reports',
      ),
      if (surface.accountant)
        const QuickAction(
          id: 'team_ledger',
          label: 'General ledger',
          icon: Icons.menu_book_outlined,
          routeName: '/w/finance/account-ledger',
        ),
      if (surface.teamConnected)
        const QuickAction(
          id: 'team_approvals',
          label: 'Approval inbox',
          icon: Icons.task_alt,
          routeName: '/w/approvals/inbox',
        ),
    ],
  );
}
