import 'spam_provider_models.dart';

/// Delegate implemented by the host app coordinator (`lib/core/coordinator/`)
/// to connect external IPC queries and labels to YourCallYourRule's real rules.
abstract class SpamProviderDelegate {
  Future<SpamQueryResult> queryNumber(SpamQueryRequest request);
  Future<bool> submitLabel(SpamLabelSubmission submission);
}
