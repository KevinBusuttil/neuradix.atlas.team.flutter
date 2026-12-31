import 'package:flutter/material.dart';
import '../../platform/core_ui/mercantis_core_ui.dart';
import 'team_access.dart';

class TeamDestination {
  const TeamDestination(
      {required this.id,
      required this.label,
      required this.icon,
      required this.location,
      this.docTypes = const {}});
  final String id;
  final String label;
  final IconData icon;
  final String location;
  final Set<String> docTypes;

  bool matches(String location) {
    final path = Uri.parse(location).path;
    if (path == this.location || path.startsWith('${this.location}/')) {
      return true;
    }
    final parts = Uri.parse(location).pathSegments;
    return parts.length >= 2 &&
        const {'list', 'form'}.contains(parts.first) &&
        docTypes.contains(parts[1]);
  }
}

const _areas = <String, (String, IconData, Set<String>)>{
  'home': ('Home', Icons.home_outlined, {}),
  'sales_fulfilment': (
    'Sales',
    Icons.receipt_long_outlined,
    {
      'Customer',
      'Lead',
      'Quotation',
      'Sales Order',
      'Sales Invoice',
      'POS Invoice'
    }
  ),
  'purchasing': (
    'Purchases',
    Icons.shopping_cart_outlined,
    {'Supplier', 'Purchase Order', 'Purchase Invoice', 'Purchase Receipt'}
  ),
  'finance': (
    'Money & finance',
    Icons.account_balance_wallet_outlined,
    {
      'Payment Entry',
      'Account',
      'GL Entry',
      'Journal Entry',
      'Bank Account',
      'Expense'
    }
  ),
  'inventory': (
    'Stock',
    Icons.inventory_2_outlined,
    {'Item', 'Warehouse', 'Stock Entry', 'Bin', 'Stock Ledger Entry'}
  ),
  'delivery': (
    'Delivery',
    Icons.local_shipping_outlined,
    {'Delivery Note', 'Delivery Route', 'Driver'}
  ),
  'approvals': ('Approvals', Icons.task_alt, {}),
  'reports': ('Reports', Icons.bar_chart_outlined, {}),
  'setup': ('Settings', Icons.settings_outlined, {}),
};

List<TeamDestination> teamDestinations(
    List<WorkspaceDescriptor> visible, TeamAccess access) {
  final result = <TeamDestination>[];
  for (final w in visible) {
    final area = _areas[w.id];
    final types = area?.$3 ?? w.docTypeItems.map((i) => i.docType).toSet();
    final allowed = switch (w.id) {
      'home' || 'setup' => true,
      'reports' => [
          'GL Entry',
          'Sales Invoice',
          'Purchase Invoice',
          'Stock Ledger Entry'
        ].any(access.read),
      'approvals' => access.operations.values
          .any((ops) => ops.contains('read') && ops.contains('submit')),
      _ => types.any(access.read),
    };
    if (!allowed) continue;
    result.add(TeamDestination(
        id: w.id,
        label: area?.$1 ?? w.navLabel,
        icon: area?.$2 ?? w.icon,
        location: w.path,
        docTypes: types));
  }
  const order = [
    'home',
    'sales_fulfilment',
    'purchasing',
    'finance',
    'inventory',
    'delivery',
    'approvals',
    'reports',
    'setup'
  ];
  int rank(TeamDestination d) => order.contains(d.id) ? order.indexOf(d.id) : 8;
  result.sort((a, b) => rank(a).compareTo(rank(b)));
  return result;
}

class TeamQuickAction {
  const TeamQuickAction(this.label, this.icon, this.location);
  final String label;
  final IconData icon;
  final String location;
}

List<TeamQuickAction> teamQuickActions(TeamAccess access,
        {required bool stock}) =>
    [
      if (access.can('Sales Invoice', 'create'))
        const TeamQuickAction(
            'Create invoice', Icons.add, '/form/Sales%20Invoice/new'),
      if (access.can('Payment Entry', 'create') &&
          access.read('Sales Invoice') &&
          access.read('Customer'))
        const TeamQuickAction(
            'Receive money', Icons.south_west, '/w/finance/receive-payment'),
      if (access.can('Payment Entry', 'create') &&
          access.read('Purchase Invoice') &&
          access.read('Supplier'))
        const TeamQuickAction(
            'Pay supplier', Icons.north_east, '/w/finance/pay-supplier'),
      if (access.read('Bank Account'))
        const TeamQuickAction('View accounts', Icons.account_balance_outlined,
            '/list/Bank%20Account'),
      if (stock && access.can('Purchase Receipt', 'create'))
        const TeamQuickAction('Receive goods', Icons.move_to_inbox_outlined,
            '/form/Purchase%20Receipt/new'),
      if (stock && access.can('Stock Entry', 'create'))
        const TeamQuickAction(
            'Move stock', Icons.swap_horiz, '/form/Stock%20Entry/new'),
    ];
