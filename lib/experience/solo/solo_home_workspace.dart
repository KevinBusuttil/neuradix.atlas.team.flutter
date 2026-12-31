import 'package:flutter/material.dart';
import '../../platform/core_ui/mercantis_core_ui.dart';
import '../../features/hub_feature.dart';
import '../../navigation/hub_surface.dart';
import '../../workspaces/home_workspace.dart';

/// Everyday owner tasks. Advanced features remain reachable in their own
/// workspaces; they are not prerequisites for making an invoice.
WorkspaceDescriptor soloHomeWorkspace(HubSurface surface) {
  final original = homeWorkspace(surface);
  if (!surface.plainLanguage) return original;
  return WorkspaceDescriptor(
    id: 'home',
    label: 'Today',
    icon: Icons.today_outlined,
    selectedIcon: Icons.today,
    subtitle: 'Your business at a glance',
    accentColor: original.accentColor,
    order: 0,
    dashboardCards: original.dashboardCards,
    quickActions: [
      for (final action in original.quickActions)
        if (const {
          'open_till',
          'new_invoice',
          'new_quote',
          'collect_payment',
          'record_expense',
          'scan_receipt'
        }.contains(action.id))
          action,
      if (surface.has(HubFeature.stock))
        const QuickAction(
          id: 'count_stock',
          label: 'Count my stock',
          icon: Icons.inventory_2_outlined,
          routeName: '/w/inventory/stock-count',
        ),
      const QuickAction(
        id: 'accountant_reports',
        label: 'Reports for my accountant',
        icon: Icons.folder_shared_outlined,
        routeName: '/w/reports/accountant-export',
        description: 'Prepare a file to give to your accountant',
      ),
    ],
  );
}
