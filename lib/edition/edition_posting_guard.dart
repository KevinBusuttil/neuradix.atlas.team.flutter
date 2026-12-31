import '../platform/core/mercantis_core.dart';
import '../ledger/ledger_derivation.dart';

/// A disconnected Team executable cannot silently become a Solo authority.
/// A configured session may remain offline: the existing Team/POS contract
/// handles that case. No session is different from a temporary network outage.
class EditionPostingGuard extends DocumentInterceptor {
  const EditionPostingGuard(
      {required this.requiresTeam, required this.hasSession});

  final bool Function() requiresTeam;
  final bool Function() hasSession;

  void _check(Document doc) {
    if (requiresTeam() &&
        !hasSession() &&
        LedgerDerivation.postingSources.contains(doc.docType)) {
      throw DocumentEngineError.validationFailed([
        const ValidationError(
          stage: 'team_connection',
          fieldKey: 'docstatus',
          message: 'Connect this device to your Atlas Team company before '
              'confirming or reversing business transactions.',
        ),
      ]);
    }
  }

  @override
  Future<void> beforeSubmit(
      DocumentEngine engine, Document doc, DocType docType) async {
    _check(doc);
  }

  @override
  Future<void> inLifecycleTransaction(DocumentEngine engine, Document doc,
      DocType docType, UnitOfWork uow, LifecycleAction action) async {
    if (action == LifecycleAction.cancel) _check(doc);
  }
}
