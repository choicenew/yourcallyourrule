import 'package:dlibphonenumber/dlibphonenumber.dart' as dlib;
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pyro_phone_marking_protocol/pyro_phone_marking_protocol.dart';
import 'package:pyro_spam_provider_bridge_driver/pyro_spam_provider_bridge_driver.dart';
import 'package:pyro_spam_provider_bridge_hub/pyro_spam_provider_bridge_hub.dart';
import 'package:pyro_spam_provider_bridge_protocol/pyro_spam_provider_bridge_protocol.dart';
import 'package:yourcallyourrule/features/labels/services/label_service.dart';
import 'package:yourcallyourrule/features/phone_caller_identity/services/caller_identity_service.dart';
import 'package:yourcallyourrule/features/phone_evaluators/config/intercept_action_config_provider.dart';
import 'package:yourcallyourrule/features/phone_evaluators/evaluators/call_policy_evaluator.dart';

/// Host-app coordinator connector binding `omnisim.spam.v1` external IPC
/// (`OmniSimSpamContentProvider`) directly to YourCallYourRule's real
/// `CallerIdentityService`, `CallPolicyEvaluator`, and `LabelService`.
///
/// Lives in `lib/core/coordinator/connectors/` per `HOST_APP_DECOUPLING_REDLINES_SPEC.md`.
class SpamProviderExchangeConnector implements SpamProviderDelegate {
  final Ref ref;

  const SpamProviderExchangeConnector({required this.ref});

  void initialize() {
    SpamProviderBridgeHub.instance.registerDelegate(this);
    SpamProviderBridgeDriver.attach();
    debugPrint('[SpamProviderConnector] Registered real YourCallYourRule delegate for omnisim.spam.v1.');
  }

  @override
  Future<SpamQueryResult> queryNumber(SpamQueryRequest request) async {
    final callerId = await ref
        .read(callerIdentityServiceProvider)
        .getCallerId(request.number, dlib.Locale.english);
    final defaultAction = ref.read(interceptActionConfigProvider);
    final verdict = ref.read(callPolicyEvaluatorProvider).evaluate(
          CallPolicyContext(
            phoneNumber: request.number,
            simSlotIndex: request.simSlot,
            labels: callerId.labels,
            defaultInterceptAction: defaultAction,
          ),
        );

    final primaryLabel = verdict.matchedLabel ??
        (callerId.labels.isNotEmpty ? callerId.labels.first : null);

    if (verdict.shouldBlock) {
      final isSilence = verdict.action?.actionName.toLowerCase().contains('silence') == true;
      return SpamQueryResult(
        verdict: isSilence ? SpamVerdict.silence : SpamVerdict.block,
        label: primaryLabel,
        score: isSilence ? 70 : 95,
        source: 'yourcallyourrule',
      );
    }

    if (callerId.labels.isNotEmpty) {
      return SpamQueryResult(
        verdict: SpamVerdict.allow,
        label: primaryLabel,
        score: 0,
        source: 'yourcallyourrule',
      );
    }

    return SpamQueryResult.unknown(source: 'yourcallyourrule');
  }

  @override
  Future<bool> submitLabel(SpamLabelSubmission submission) async {
    final labelService = ref.read(labelServiceProvider);
    final existing = await labelService.getLabelByPhoneNumber(submission.number);
    final labelId = (submission.label != null && submission.label!.trim().isNotEmpty)
        ? submission.label!.trim()
        : submission.verdict.wireValue;
    final displayName = (submission.note != null && submission.note!.trim().isNotEmpty)
        ? submission.note!.trim()
        : labelId;

    if (existing != null) {
      await labelService.updateLabel(
        existing.copyWith(
          labelId: labelId,
          name: displayName,
          isEnabled: true,
        ),
      );
    } else {
      await labelService.addLabel(
        LabelPhoneEntry(
          id: 'omnisim:${submission.simSlot ?? 'all'}:${submission.number}',
          phoneNumber: submission.number,
          labelId: labelId,
          name: displayName,
          isEnabled: true,
        ),
      );
    }
    return true;
  }
}
