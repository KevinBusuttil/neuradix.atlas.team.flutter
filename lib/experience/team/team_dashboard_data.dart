import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../platform/core/mercantis_core.dart';
import '../../platform/core_ui/mercantis_core_ui.dart';
import '../../sync/company_sync.dart';
import '../../team/team_session.dart';
import 'team_access.dart';

class TeamMoneySummary {
  const TeamMoneySummary(this.amounts, {this.count = 0, this.problem});

  /// Never combine transaction currencies or invent an exchange rate.
  final Map<String, num> amounts;
  final int count;
  final String? problem;
}

class TeamActivity {
  const TeamActivity(
      {required this.id,
      required this.type,
      required this.status,
      required this.changedAt});
  final String id;
  final String type;
  final String status;
  final DateTime changedAt;
  String get route =>
      '/form/${Uri.encodeComponent(type)}/${Uri.encodeComponent(id)}';
}

class TeamDashboardData {
  const TeamDashboardData(
      {required this.asOf,
      this.cash,
      this.receivables,
      this.billsDue,
      this.drafts = const {},
      this.recent = const [],
      this.problem});
  final DateTime asOf;
  final TeamMoneySummary? cash;
  final TeamMoneySummary? receivables;
  final TeamMoneySummary? billsDue;

  /// Drafts are not labelled as approvals or orders ready to dispatch.
  final Map<String, int> drafts;
  final List<TeamActivity> recent;
  final String? problem;
}

/// Read-only projection of the current Team cache. It does not submit, settle,
/// recost or sync a document. The cache's last sync is shown separately.
class TeamDashboardRepository {
  TeamDashboardRepository(this.list);
  final DocumentListFn list;

  Future<TeamDashboardData> load(
      {required TeamAccess access,
      required TeamSession? session,
      required Set<String> roles,
      required DateTime now}) async {
    final today = DateTime(now.year, now.month, now.day);
    if (session == null) {
      return TeamDashboardData(
          asOf: today,
          problem:
              'Connect this device to a Team business to see its overview.');
    }
    // The existing client stores one connected book. Resolve its local Company
    // before reading totals; ambiguous multi-company caches fail closed.
    final companies = access.read('Company')
        ? await list('Company', userRoles: roles)
        : <Document>[];
    final matches = companies.where((c) => c.id == session.companyId).toList();
    final company = matches.length == 1
        ? matches.single
        : companies.length == 1
            ? companies.single
            : null;
    if (company == null) {
      return TeamDashboardData(
          asOf: today,
          problem: companies.isEmpty
              ? 'Business details are unavailable for this account. Your permitted areas remain in the menu.'
              : 'The local business context is ambiguous. Review the Team connection before using totals.');
    }
    final currency = access.readFields('Company', ['default_currency'])
        ? _text(company['default_currency'])
        : '';
    final scope = {company.id, session.companyId};
    bool inScope(Document d) {
      final declared = [d.company, d.payload['company']]
          .map(_text)
          .where((v) => v.isNotEmpty)
          .toList();
      // Older records lack a company field in the single-book local store.
      return declared.isEmpty
          ? companies.length == 1
          : declared.every(scope.contains);
    }

    final cache = <String, List<Document>>{};
    Future<List<Document>> read(String type) async {
      if (!access.read(type)) return const [];
      return cache[type] ??=
          (await list(type, userRoles: roles)).where(inScope).toList();
    }

    TeamMoneySummary? cash;
    if (access.readFields('Account', ['account_type']) &&
        access.readFields('GL Entry', [
          'account',
          'posting_date',
          'debit',
          'credit',
          'base_debit',
          'base_credit',
          'currency'
        ])) {
      final accounts = (await read('Account'))
          .where(
              (a) => const {'Cash', 'Bank'}.contains(_text(a['account_type'])))
          .map((a) => a.id)
          .toSet();
      num balance = 0;
      String? problem = currency.isEmpty
          ? 'Set the business currency to show a cash total.'
          : null;
      for (final row in await read('GL Entry')) {
        if (!accounts.contains(_text(row['account']))) continue;
        final date = _date(row['posting_date']);
        if (date == null) {
          problem =
              'Some cash entries have no valid posting date. Review the ledger.';
          continue;
        }
        if (date.isAfter(today)) continue;
        final debit = _number(row['base_debit']);
        final credit = _number(row['base_credit']);
        if (debit != null && credit != null) {
          balance += debit - credit;
        } else if (_text(row['currency']).isEmpty ||
            row['currency'] == currency) {
          final d = _number(row['debit']);
          final c = _number(row['credit']);
          if (d == null || c == null) {
            problem = 'Some cash amounts are unavailable. Review the ledger.';
          } else {
            balance += d - c;
          }
        } else {
          problem =
              'Some cash entries lack base-currency values. Review the ledger.';
        }
      }
      cash = TeamMoneySummary(problem == null ? {currency: balance} : {},
          count: accounts.length, problem: problem);
    }
    Future<TeamMoneySummary?> outstanding(String type,
        {required bool dueOnly}) async {
      if (!access.readFields(type, [
        'outstanding_amount',
        'currency',
        'posting_date',
        if (dueOnly) 'due_date'
      ])) {
        return null;
      }
      final amounts = <String, num>{};
      var count = 0;
      String? problem;
      for (final doc in await read(type)) {
        if (!doc.isSubmitted) continue;
        final posted = _date(doc['posting_date']);
        if (posted == null) {
          problem = 'Some posting dates are missing. Review the invoices.';
          continue;
        }
        if (posted.isAfter(today)) continue;
        final amount = _number(doc['outstanding_amount']);
        if (amount == null) {
          problem =
              'Some outstanding amounts are unavailable. Review the invoices.';
          continue;
        }
        if (amount == 0 || (dueOnly && amount < 0)) continue;
        if (dueOnly) {
          final due = _date(doc['due_date']) ?? posted;
          if (due.isAfter(today.add(const Duration(days: 7)))) continue;
        }
        final code =
            _text(doc['currency']).isEmpty ? currency : _text(doc['currency']);
        if (code.isEmpty) {
          problem = 'Some invoices have no currency. Review business details.';
          continue;
        }
        amounts[code] = (amounts[code] ?? 0) + amount;
        count++;
      }
      if (count == 0 && currency.isNotEmpty) amounts[currency] = 0;
      if (count == 0 && currency.isEmpty) {
        problem ??= 'Set the business currency to show amounts.';
      }
      return TeamMoneySummary(problem == null ? amounts : {},
          count: count, problem: problem);
    }

    final receivables = await outstanding('Sales Invoice', dueOnly: false);
    final bills = await outstanding('Purchase Invoice', dueOnly: true);
    final drafts = <String, int>{};
    final recent = <TeamActivity>[];
    for (final type in const [
      'Sales Invoice',
      'Purchase Invoice',
      'Payment Entry',
      'Sales Order',
      'Purchase Order',
      'Purchase Receipt',
      'Delivery Note',
      'Stock Entry'
    ]) {
      if (!access.read(type)) continue;
      final docs = await read(type);
      drafts[type] = docs.where((d) => d.isDraft).length;
      for (final doc in docs) {
        recent.add(TeamActivity(
            id: doc.id,
            type: type,
            status: doc.isDraft
                ? 'Draft'
                : doc.isCancelled
                    ? 'Cancelled'
                    : 'Posted',
            changedAt: doc.modifiedAt ?? doc.createdAt));
      }
    }
    recent.sort((a, b) {
      final date = b.changedAt.compareTo(a.changedAt);
      return date != 0 ? date : a.id.compareTo(b.id);
    });
    return TeamDashboardData(
        asOf: today,
        cash: cash,
        receivables: receivables,
        billsDue: bills,
        drafts: drafts,
        recent: recent.take(5).toList());
  }

  static String _text(dynamic value) => value?.toString().trim() ?? '';
  static num? _number(dynamic value) {
    final n = value is num ? value : num.tryParse(_text(value));
    return n != null && n.isFinite ? n : null;
  }

  static DateTime? _date(dynamic value) {
    final date = value is DateTime
        ? value
        : value is int
            ? DateTime.fromMillisecondsSinceEpoch(value)
            : DateTime.tryParse(_text(value));
    return date == null ? null : DateTime(date.year, date.month, date.day);
  }
}

/// Coalesce document events; refresh after local edits and completed pulls.
/// No timer-driven network request and no additional sync loop.
final teamDashboardChangesProvider = StreamProvider.autoDispose<int>((ref) {
  final stream = StreamController<int>();
  Timer? debounce;
  var revision = 0;
  void changed() {
    debounce?.cancel();
    debounce = Timer(const Duration(milliseconds: 200), () {
      if (!stream.isClosed) stream.add(++revision);
    });
  }

  final events = ref.watch(eventEmitterProvider);
  final tokens = [
    events.subscribe<DocumentSavedEvent>((_) => changed()),
    events.subscribe<DocumentSubmittedEvent>((_) => changed()),
    events.subscribe<DocumentCancelledEvent>((_) => changed()),
    events.subscribe<DocumentDeletedEvent>((_) => changed())
  ];
  ref.onDispose(() {
    debounce?.cancel();
    for (final token in tokens) {
      token.cancel();
    }
    stream.close();
  });
  return stream.stream;
});

final teamDashboardRepositoryProvider =
    FutureProvider<TeamDashboardRepository>((ref) async {
  final user = ref.watch(currentUserProvider);
  final engine = await ref.watch(documentEngineProvider.future);
  return TeamDashboardRepository((type,
          {filters, whereExpression, sortBy, limit, offset, userRoles}) =>
      engine.list(type,
          filters: filters,
          whereExpression: whereExpression,
          sortBy: sortBy,
          limit: limit,
          offset: offset,
          userRoles: user.roles,
          context: ExecutionContext(
              operatorId: user.id,
              deviceId: engine.deviceId,
              roles: user.roles)));
});

final teamDashboardNowProvider =
    Provider<DateTime Function()>((_) => DateTime.now);

final teamDashboardProvider =
    FutureProvider.autoDispose<TeamDashboardData>((ref) async {
  ref.watch(teamDashboardChangesProvider);
  ref.watch(
      companySyncProvider.select((value) => value.asData?.value.lastSyncedAt));
  final session = ref.watch(teamSessionProvider);
  final roles = ref.watch(currentUserProvider).roles;
  final access = await ref.watch(teamAccessProvider.future);
  final repository = await ref.watch(teamDashboardRepositoryProvider.future);
  return repository.load(
      access: access,
      session: session,
      roles: roles,
      now: ref.watch(teamDashboardNowProvider)());
});
