import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../features/hub_feature.dart';
import '../../navigation/hub_surface.dart';
import '../../sync/company_sync.dart';
import 'team_access.dart';
import 'team_dashboard_data.dart';
import 'team_navigation.dart';

/// C02: real Team overview. Routes lead to existing review/forms; no dashboard
/// tap posts a financial event. All figures come from the scoped cache read model.
class TeamDashboard extends ConsumerWidget {
  const TeamDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(teamAccessProvider);
    final data = ref.watch(teamDashboardProvider);
    final cs = Theme.of(context).colorScheme;
    void refresh() => ref.invalidate(teamDashboardProvider);
    return RefreshIndicator(
        onRefresh: () async {
          refresh();
          await ref.read(teamDashboardProvider.future);
        },
        child: SingleChildScrollView(
          key: const PageStorageKey('team-overview-scroll'),
          physics: const AlwaysScrollableScrollPhysics(),
          child: Center(
              child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: Padding(
              padding: EdgeInsets.all(
                  MediaQuery.sizeOf(context).width < 600 ? 16 : 28),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 16,
                        runSpacing: 12,
                        children: [
                          Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Semantics(
                                    header: true,
                                    child: Text('Business overview',
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineLarge)),
                                const SizedBox(height: 8),
                                Text(
                                    'A clear view of your business and the work ahead.',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: cs.onSurfaceVariant)),
                              ]),
                          OutlinedButton.icon(
                              onPressed: refresh,
                              icon: const Icon(Icons.refresh, size: 18),
                              label: const Text('Refresh overview')),
                        ]),
                    const SizedBox(height: 20),
                    const _CacheStatus(),
                    const SizedBox(height: 24),
                    if (access.hasError)
                      _MessageCard(
                          title: 'Access information unavailable',
                          message:
                              'We could not check your permissions. Try again to load your workspace.',
                          action: 'Retry access check',
                          onAction: () {
                            ref.invalidate(teamAccessProvider);
                            refresh();
                          })
                    else if (access.isLoading || data.isLoading)
                      const _LoadingOverview()
                    else
                      data.when(
                        skipLoadingOnRefresh: false,
                        loading: () => const _LoadingOverview(),
                        error: (_, __) => _MessageCard(
                            title: 'Overview could not be loaded',
                            message:
                                'Your figures are unavailable. Retry the overview or open an area from the menu.',
                            action: 'Retry overview',
                            onAction: refresh),
                        data: (snapshot) => _OverviewBody(
                            data: snapshot,
                            access: access.requireValue,
                            stock: ref
                                .watch(hubSurfaceProvider)
                                .has(HubFeature.stock)),
                      ),
                    const SizedBox(height: 28),
                  ]),
            ),
          )),
        ));
  }
}

class _CacheStatus extends ConsumerWidget {
  const _CacheStatus();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = ref.watch(companySyncProvider);
    final message = status.when(
      loading: () => 'Checking sync status · figures use this device’s cache',
      error: (_, __) => 'Sync status unavailable · figures may be out of date',
      data: (s) {
        final last = s.lastSyncedAt == null
            ? 'No confirmed sync in this session'
            : 'Last sync ${DateFormat('d MMM, HH:mm').format(s.lastSyncedAt!.toLocal())}';
        if (s.phase == SyncPhase.error) return 'Sync needs attention · $last';
        if (s.phase == SyncPhase.syncing) {
          return 'Syncing · showing cached figures';
        }
        return '$last${s.pending > 0 ? ' · ${s.pending} pending' : ''}${s.failed > 0 ? ' · ${s.failed} rejected' : ''}';
      },
    );
    final cs = Theme.of(context).colorScheme;
    return Wrap(
        spacing: 8,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Icon(Icons.cloud_outlined, size: 18, color: cs.onSurfaceVariant),
          Text(message,
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(color: cs.onSurfaceVariant)),
          TextButton(
              onPressed: () => context.go('/w/setup/company-sync'),
              child: const Text('Sync details')),
        ]);
  }
}

class _OverviewBody extends StatelessWidget {
  const _OverviewBody(
      {required this.data, required this.access, required this.stock});
  final TeamDashboardData data;
  final TeamAccess access;
  final bool stock;

  @override
  Widget build(BuildContext context) {
    final actions = teamQuickActions(access, stock: stock);
    final summaries = <Widget>[
      if (data.receivables case final summary?)
        _MoneyCard(
            title: 'Customer outstanding',
            summary: summary,
            subtitle:
                '${summary.count} open invoice${summary.count == 1 ? '' : 's'} · current balances',
            location: '/list/Sales%20Invoice',
            action: 'View invoices'),
      if (data.billsDue case final summary?)
        _MoneyCard(
            title: 'Bills due',
            summary: summary,
            subtitle:
                'Next 7 days, including overdue · ${summary.count} bill${summary.count == 1 ? '' : 's'}',
            location: '/list/Purchase%20Invoice',
            action: 'Review bills'),
    ];
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (data.problem case final problem?)
        _MessageCard(
            title: 'Your Team workspace',
            message: problem,
            action: 'Review Team connection',
            onAction: () => context.go('/w/setup/team')),
      if (data.problem == null)
        LayoutBuilder(builder: (context, bounds) {
          final hero = data.cash != null
              ? _MoneyCard(
                  title: 'Cash across accounts',
                  summary: data.cash!,
                  subtitle:
                      'GL base currency · as at ${DateFormat('d MMM y').format(data.asOf)}',
                  location: '/w/finance/account-ledger',
                  action: 'Open ledger',
                  hero: true)
              : _TaskHero(
                  drafts: data.drafts.values.fold<int>(0, (a, b) => a + b));
          if (bounds.maxWidth >= 860 && summaries.isNotEmpty) {
            return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(flex: 5, child: hero),
              const SizedBox(width: 20),
              Expanded(
                  flex: 3,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        for (final card in summaries)
                          Padding(
                              padding: const EdgeInsets.only(bottom: 16),
                              child: card)
                      ])),
            ]);
          }
          return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                hero,
                for (final card in summaries)
                  Padding(padding: const EdgeInsets.only(top: 16), child: card)
              ]);
        }),
      if (actions.isNotEmpty) ...[
        const SizedBox(height: 24),
        Wrap(spacing: 12, runSpacing: 12, children: [
          for (final action in actions) _QuickAction(action: action)
        ]),
      ],
      const SizedBox(height: 28),
      if (data.problem == null)
        LayoutBuilder(builder: (context, bounds) {
          final recent = _RecentActivity(items: data.recent);
          final attention = _Attention(drafts: data.drafts);
          if (bounds.maxWidth >= 860) {
            return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(flex: 5, child: recent),
              const SizedBox(width: 20),
              Expanded(flex: 3, child: attention),
            ]);
          }
          return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [recent, const SizedBox(height: 16), attention]);
        }),
    ]);
  }
}

class _MoneyCard extends StatelessWidget {
  const _MoneyCard(
      {required this.title,
      required this.summary,
      required this.subtitle,
      required this.location,
      required this.action,
      this.hero = false});
  final String title;
  final TeamMoneySummary summary;
  final String subtitle;
  final String location;
  final String action;
  final bool hero;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = cs.brightness == Brightness.dark;
    return _Surface(
      color: hero ? Color(dark ? 0xFF222B47 : 0xFFE7EDFF) : null,
      onTap: hero ? null : () => context.go(location),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
              child: Text(title,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge
                      ?.copyWith(color: cs.onSurfaceVariant))),
          if (!hero) Icon(Icons.arrow_forward, size: 18, color: cs.primary),
        ]),
        SizedBox(height: hero ? 24 : 12),
        if (summary.problem case final problem?)
          Text(problem,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: cs.error))
        else
          for (final entry in summary.amounts.entries)
            Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: SelectableText(
                    NumberFormat.currency(
                            locale: 'en',
                            name: entry.key,
                            symbol: '${entry.key} ')
                        .format(entry.value),
                    style: TextStyle(
                        fontFamily: 'DM Sans',
                        fontSize: hero ? 42 : 28,
                        fontWeight: FontWeight.w700,
                        letterSpacing: hero ? -1 : -.5,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        color: cs.onSurface))),
        const SizedBox(height: 8),
        Text(subtitle,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: cs.onSurfaceVariant)),
        if (hero) ...[
          const SizedBox(height: 20),
          Text('${summary.count} cash / bank accounts',
              style: Theme.of(context).textTheme.bodySmall)
        ],
        if (hero) ...[
          const SizedBox(height: 12),
          TextButton.icon(
              onPressed: () => context.go(location),
              label: Text(action),
              icon: const Icon(Icons.arrow_forward, size: 18),
              iconAlignment: IconAlignment.end)
        ],
      ]),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({required this.action});
  final TeamQuickAction action;
  @override
  Widget build(BuildContext context) => SizedBox(
        width: 124,
        child: TextButton(
            onPressed: () => context.go(action.location),
            style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.onSurface,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20))),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      shape: BoxShape.circle),
                  child: Icon(action.icon)),
              const SizedBox(height: 10),
              Text(action.label, textAlign: TextAlign.center),
            ])),
      );
}

class _TaskHero extends StatelessWidget {
  const _TaskHero({required this.drafts});
  final int drafts;
  @override
  Widget build(BuildContext context) => _Surface(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Icon(Icons.work_outline, size: 32),
        const SizedBox(height: 20),
        Text('Your work, at a glance',
            style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 12),
        Text(drafts == 0
            ? 'No drafts in your accessible areas.'
            : '$drafts drafts across your accessible areas.'),
        const SizedBox(height: 12),
        const Text(
            'Use the quick actions or choose an area from the menu to get started.'),
      ]));
}

class _RecentActivity extends StatelessWidget {
  const _RecentActivity({required this.items});
  final List<TeamActivity> items;
  @override
  Widget build(BuildContext context) => _Surface(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Semantics(
            header: true,
            child: Text('Recently changed',
                style: Theme.of(context).textTheme.titleLarge)),
        const SizedBox(height: 8),
        const Text('Latest records on this device'),
        const SizedBox(height: 16),
        if (items.isEmpty)
          const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Text(
                  'No activity yet. Records you can access will appear here.')),
        for (final item in items)
          Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
                  leading: CircleAvatar(
                      backgroundColor:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                      foregroundColor:
                          Theme.of(context).colorScheme.onSurfaceVariant,
                      child: const Icon(Icons.description_outlined, size: 20)),
                  title: Text(item.id,
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: Text(
                      '${item.type} · ${item.status}\n${DateFormat('d MMM, HH:mm').format(item.changedAt.toLocal())}'),
                  trailing: const Icon(Icons.chevron_right, size: 20),
                  onTap: () => context.go(item.route))),
      ]));
}

class _Attention extends StatelessWidget {
  const _Attention({required this.drafts});
  final Map<String, int> drafts;
  @override
  Widget build(BuildContext context) {
    final pending = drafts.entries.where((e) => e.value > 0).toList();
    return _Surface(
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Semantics(
          header: true,
          child: Text('Needs your attention',
              style: Theme.of(context).textTheme.titleLarge)),
      const SizedBox(height: 12),
      if (pending.isEmpty)
        const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Text('No drafts to review in your accessible areas.')),
      for (final entry in pending)
        ListTile(
            contentPadding: const EdgeInsets.symmetric(vertical: 8),
            leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                foregroundColor: Theme.of(context).colorScheme.primary,
                child: Text('${entry.value}')),
            title: Text('${entry.key} drafts',
                style: const TextStyle(fontWeight: FontWeight.w700)),
            subtitle: const Text('Open register to review'),
            trailing: const Icon(Icons.chevron_right, size: 20),
            onTap: () => context.go('/list/${Uri.encodeComponent(entry.key)}')),
    ]));
  }
}

class _Surface extends StatelessWidget {
  const _Surface({required this.child, this.color, this.onTap});
  final Widget child;
  final Color? color;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => Card(
      color: color,
      child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(24),
          child: Padding(padding: const EdgeInsets.all(24), child: child)));
}

class _MessageCard extends StatelessWidget {
  const _MessageCard(
      {required this.title,
      required this.message,
      required this.action,
      required this.onAction});
  final String title;
  final String message;
  final String action;
  final VoidCallback onAction;
  @override
  Widget build(BuildContext context) => _Surface(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Text(message),
        const SizedBox(height: 16),
        FilledButton(onPressed: onAction, child: Text(action)),
      ]));
}

class _LoadingOverview extends StatelessWidget {
  const _LoadingOverview();
  @override
  Widget build(BuildContext context) => const _Surface(
          child: Padding(
        padding: EdgeInsets.symmetric(vertical: 40),
        child: Column(children: [
          CircularProgressIndicator(
              semanticsLabel: 'Loading business overview'),
          SizedBox(height: 20),
          Text('Loading your overview…'),
        ]),
      ));
}
