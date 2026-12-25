import 'package:pyro_spam_provider_bridge_protocol/pyro_spam_provider_bridge_protocol.dart';

/// Stateless dumb hub coordinating the `omnisim.spam.v1` external IPC surface.
///
/// The host app registers a [SpamProviderDelegate] from `lib/core/coordinator/`
/// so this package maintains zero horizontal dependencies on other sub-packages.
class SpamProviderBridgeHub {
  SpamProviderBridgeHub._();

  static final SpamProviderBridgeHub instance = SpamProviderBridgeHub._();

  SpamProviderDelegate? _delegate;

  void registerDelegate(SpamProviderDelegate delegate) {
    _delegate = delegate;
  }

  void clearDelegate() {
    _delegate = null;
  }

  /// Handles an incoming query with fail-open semantics (`unknown` on missing
  /// delegate or unexpected error) so legitimate calls are never dropped.
  Future<SpamQueryResult> handleQuery({
    required String rawNumber,
    int? simSlot,
  }) async {
    final normalized = SpamProviderContract.normalizeNumber(rawNumber);
    final delegate = _delegate;
    if (normalized.isEmpty || delegate == null) {
      return SpamQueryResult.unknown();
    }
    try {
      return await delegate.queryNumber(
        SpamQueryRequest(number: normalized, simSlot: simSlot),
      );
    } catch (_) {
      return SpamQueryResult.unknown();
    }
  }

  /// Handles a user label/annotation write-back request.
  Future<bool> handleLabel(SpamLabelSubmission submission) async {
    final normalized = SpamProviderContract.normalizeNumber(submission.number);
    final delegate = _delegate;
    if (normalized.isEmpty || delegate == null) {
      return false;
    }
    try {
      return await delegate.submitLabel(
        SpamLabelSubmission(
          number: normalized,
          verdict: submission.verdict,
          label: submission.label,
          note: submission.note,
          simSlot: submission.simSlot,
          reporter: submission.reporter,
        ),
      );
    } catch (_) {
      return false;
    }
  }
}
