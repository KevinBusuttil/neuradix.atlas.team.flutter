import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../platform/core_ui/mercantis_core_ui.dart';
import '../../team/team_session.dart';
import 'team_access.dart';
import 'team_navigation.dart';

class TeamShell extends ConsumerWidget {
  const TeamShell({super.key, required this.location, required this.child});
  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access =
        ref.watch(teamAccessProvider).asData?.value ?? const TeamAccess();
    final destinations =
        teamDestinations(ref.watch(visibleWorkspacesProvider), access);
    final width = MediaQuery.sizeOf(context).width;
    final phone = width < 600;
    final compact = width < 1100;
    final company = ref.watch(teamSessionProvider)?.companyName;
    final companyLabel =
        company == null || company.isEmpty ? 'Team business' : company;
    final primary = destinations
        .where((d) => const {'home', 'sales_fulfilment', 'inventory', 'finance'}
            .contains(d.id))
        .take(3)
        .toList();
    var selected = primary.indexWhere((d) => d.matches(location));
    if (selected < 0) selected = primary.length;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.keyK, control: true): () =>
            showGlobalSearch(context),
        const SingleActivator(LogicalKeyboardKey.keyK, meta: true): () =>
            showGlobalSearch(context),
      },
      child: Focus(
          autofocus: true,
          child: Scaffold(
            body: SafeArea(
                child: Row(children: [
              if (!phone)
                _Sidebar(
                    destinations: destinations,
                    location: location,
                    compact: compact,
                    company: companyLabel),
              Expanded(
                  child: Column(children: [
                _TopBar(compact: compact, phone: phone, company: companyLabel),
                Expanded(child: child),
              ])),
            ])),
            bottomNavigationBar: phone
                ? MediaQuery.withClampedTextScaling(
                    maxScaleFactor: 1.15,
                    child: NavigationBar(
                      selectedIndex: selected,
                      destinations: [
                        for (final d in primary)
                          NavigationDestination(
                              icon: Icon(d.icon),
                              label: d.id == 'finance' ? 'Money' : d.label),
                        const NavigationDestination(
                            icon: Icon(Icons.menu), label: 'More'),
                      ],
                      onDestinationSelected: (index) {
                        if (index < primary.length) {
                          context.go(primary[index].location);
                        } else {
                          _showMore(context, destinations,
                              primary.map((d) => d.id).toSet());
                        }
                      },
                    ),
                  )
                : null,
          )),
    );
  }

  void _showMore(BuildContext context, List<TeamDestination> destinations,
      Set<String> primary) {
    showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        isScrollControlled: true,
        builder: (sheet) => DraggableScrollableSheet(
              expand: false,
              initialChildSize: .65,
              minChildSize: .3,
              maxChildSize: .95,
              builder: (_, controller) => SafeArea(
                  top: false,
                  child: ListView(
                    controller: controller,
                    padding: const EdgeInsets.all(16),
                    children: [
                      Semantics(
                          header: true,
                          child: Text('More',
                              style: Theme.of(context).textTheme.titleLarge)),
                      const SizedBox(height: 16),
                      for (final d
                          in destinations.where((d) => !primary.contains(d.id)))
                        _NavItem(
                            destination: d,
                            selected: d.matches(location),
                            onTap: () {
                              Navigator.pop(sheet);
                              context.go(d.location);
                            }),
                    ],
                  )),
            ));
  }
}

class _Sidebar extends StatelessWidget {
  const _Sidebar(
      {required this.destinations,
      required this.location,
      required this.compact,
      required this.company});
  final List<TeamDestination> destinations;
  final String location;
  final bool compact;
  final String company;

  @override
  Widget build(BuildContext context) => Material(
        color: Theme.of(context).colorScheme.surface,
        child: SizedBox(
            width: compact ? 80 : 228,
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                      padding:
                          EdgeInsets.fromLTRB(compact ? 20 : 24, 24, 16, 24),
                      child: AtlasTeamMark(compact: compact)),
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: compact
                          ? IconButton(
                              onPressed: () => context.go('/w/setup/team'),
                              tooltip: 'Team connection: $company',
                              icon: const Icon(Icons.business_outlined))
                          : OutlinedButton.icon(
                              onPressed: () => context.go('/w/setup/team'),
                              icon:
                                  const Icon(Icons.business_outlined, size: 18),
                              label: Text(company,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis))),
                  const SizedBox(height: 20),
                  Expanded(
                      child: ListView(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          children: [
                        for (final d
                            in destinations.where((d) => d.id != 'setup'))
                          Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: _NavItem(
                                  destination: d,
                                  selected: d.matches(location),
                                  compact: compact,
                                  onTap: () => context.go(d.location))),
                      ])),
                  Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(children: [
                        for (final d
                            in destinations.where((d) => d.id == 'setup'))
                          _NavItem(
                              destination: d,
                              selected: d.matches(location),
                              compact: compact,
                              onTap: () => context.go(d.location)),
                        if (!compact)
                          Padding(
                              padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
                              child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text('ATLAS TEAM',
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelSmall
                                          ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .onSurfaceVariant,
                                              letterSpacing: 1)))),
                      ])),
                ])),
      );
}

class _NavItem extends StatelessWidget {
  const _NavItem(
      {required this.destination,
      required this.selected,
      required this.onTap,
      this.compact = false});
  final TeamDestination destination;
  final bool selected;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = selected ? cs.primary : cs.onSurfaceVariant;
    final content = Semantics(
      selected: selected,
      button: true,
      label: compact ? destination.label : null,
      child: Material(
          color: selected ? cs.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(14),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: compact ? 0 : 14, vertical: 12),
                  child: Row(
                      mainAxisAlignment: compact
                          ? MainAxisAlignment.center
                          : MainAxisAlignment.start,
                      children: [
                        Icon(destination.icon, size: 22, color: color),
                        if (!compact) ...[
                          const SizedBox(width: 14),
                          Expanded(
                              child: Text(destination.label,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                          color: color,
                                          fontWeight: selected
                                              ? FontWeight.w700
                                              : FontWeight.w400)))
                        ],
                      ])),
            ),
          )),
    );
    return compact
        ? Tooltip(message: destination.label, child: content)
        : content;
  }
}

class _TopBar extends ConsumerWidget {
  const _TopBar(
      {required this.compact, required this.phone, required this.company});
  final bool compact;
  final bool phone;
  final String company;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cs = Theme.of(context).colorScheme;
    final unread =
        ref.watch(notificationUnreadForCurrentUserProvider).asData?.value;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: phone ? 12 : 28, vertical: 12),
      child: Row(children: [
        if (phone)
          const AtlasTeamMark(compact: true)
        else
          Expanded(
              child: Text('Team / $company',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(color: cs.onSurfaceVariant))),
        if (phone) const Spacer(),
        if (compact)
          IconButton(
              onPressed: () => showGlobalSearch(context),
              tooltip: 'Search your business (Ctrl or Command K)',
              icon: const Icon(Icons.search))
        else
          SizedBox(
              width: 280,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                    backgroundColor: cs.surface,
                    foregroundColor: cs.onSurfaceVariant,
                    alignment: Alignment.centerLeft),
                onPressed: () => showGlobalSearch(context),
                icon: const Icon(Icons.search, size: 20),
                label: const Text('Search your business'),
              )),
        const SizedBox(width: 8),
        IconButton(
            onPressed: () => context.go('/w/home/notifications'),
            tooltip: unread == null
                ? 'Notifications'
                : 'Notifications ($unread unread)',
            icon: Badge.count(
                count: unread ?? 0,
                isLabelVisible: (unread ?? 0) > 0,
                child: const Icon(Icons.notifications_outlined))),
        const TeamAppearanceMenu(),
      ]),
    );
  }
}

class TeamAppearanceMenu extends ConsumerWidget {
  const TeamAppearanceMenu({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) =>
      PopupMenuButton<ThemeMode>(
        tooltip: 'Appearance',
        icon: const Icon(Icons.contrast),
        initialValue: ref.watch(themeModeProvider),
        onSelected: (mode) =>
            ref.read(themeModeProvider.notifier).setMode(mode),
        itemBuilder: (_) => [
          for (final mode in ThemeMode.values)
            CheckedPopupMenuItem(
                value: mode,
                checked: ref.read(themeModeProvider) == mode,
                child: Text(switch (mode) {
                  ThemeMode.system => 'Use system theme',
                  ThemeMode.light => 'Light theme',
                  ThemeMode.dark => 'Dark theme'
                })),
        ],
      );
}

/// Original Atlas identity drawn locally; no external logo or asset service.
class AtlasTeamMark extends StatelessWidget {
  const AtlasTeamMark({super.key, this.compact = false});
  final bool compact;
  @override
  Widget build(BuildContext context) => Semantics(
        label: 'Atlas Team',
        image: true,
        child: ExcludeSemantics(
            child: Row(mainAxisSize: MainAxisSize.min, children: [
          CustomPaint(
              size: const Size(32, 32),
              painter: _MarkPainter(Theme.of(context).colorScheme.onSurface)),
          if (!compact) ...[
            const SizedBox(width: 12),
            Text('atlas',
                style: Theme.of(context)
                    .textTheme
                    .headlineLarge
                    ?.copyWith(fontSize: 28, letterSpacing: -1))
          ],
        ])),
      );
}

class _MarkPainter extends CustomPainter {
  const _MarkPainter(this.color);
  final Color color;
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.4
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
        Path()
          ..moveTo(2, 29)
          ..lineTo(12, 3)
          ..lineTo(22, 29)
          ..moveTo(7, 18)
          ..lineTo(17, 18)
          ..moveTo(17, 29)
          ..lineTo(24, 12)
          ..lineTo(31, 29),
        paint);
  }

  @override
  bool shouldRepaint(_MarkPainter oldDelegate) => color != oldDelegate.color;
}
