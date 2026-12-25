import 'package:pyro_spam_provider_bridge_hub/pyro_spam_provider_bridge_hub.dart';
import 'package:pyro_spam_provider_bridge_protocol/pyro_spam_provider_bridge_protocol.dart';
import 'package:test/test.dart';

class _FakeDelegate implements SpamProviderDelegate {
  final Map<String, SpamQueryResult> results = <String, SpamQueryResult>{};
  final List<SpamLabelSubmission> labels = <SpamLabelSubmission>[];
  bool shouldThrow = false;

  @override
  Future<SpamQueryResult> queryNumber(SpamQueryRequest request) async {
    if (shouldThrow) throw StateError('boom');
    return results[request.number] ?? SpamQueryResult.unknown();
  }

  @override
  Future<bool> submitLabel(SpamLabelSubmission submission) async {
    if (shouldThrow) throw StateError('boom');
    labels.add(submission);
    results[submission.number] = SpamQueryResult(
      verdict: submission.verdict,
      label: submission.label,
      score: submission.verdict == SpamVerdict.block ? 95 : 0,
      source: 'yourcallyourrule',
    );
    return true;
  }
}

void main() {
  final hub = SpamProviderBridgeHub.instance;

  setUp(() => hub.clearDelegate());

  test('fails open when no delegate is registered', () async {
    final res = await hub.handleQuery(rawNumber: '+1 (555) 0100', simSlot: 0);
    expect(res.verdict, SpamVerdict.unknown);
    expect(await hub.handleLabel(const SpamLabelSubmission(
      number: '+15550100',
      verdict: SpamVerdict.block,
    )), isFalse);
  });

  test('normalizes number, submits label, and queries updated result', () async {
    final delegate = _FakeDelegate();
    hub.registerDelegate(delegate);

    final ok = await hub.handleLabel(const SpamLabelSubmission(
      number: '+1 (555) 0999',
      verdict: SpamVerdict.block,
      label: 'Telemarketer',
      simSlot: 1,
      reporter: 'omnisim',
    ));
    expect(ok, isTrue);
    expect(delegate.labels.single.number, '+15550999');

    final res = await hub.handleQuery(rawNumber: '+1 555-0999', simSlot: 1);
    expect(res.verdict, SpamVerdict.block);
    expect(res.label, 'Telemarketer');
    expect(res.score, 95);
    expect(res.source, 'yourcallyourrule');
  });

  test('fails open on delegate exception', () async {
    final delegate = _FakeDelegate()..shouldThrow = true;
    hub.registerDelegate(delegate);

    final res = await hub.handleQuery(rawNumber: '+15550100');
    expect(res.verdict, SpamVerdict.unknown);
    expect(
      await hub.handleLabel(const SpamLabelSubmission(
        number: '+15550100',
        verdict: SpamVerdict.block,
      )),
      isFalse,
    );
  });
}
