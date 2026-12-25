/// Canonical constants and data models for the `omnisim.spam.v1` contract.
class SpamProviderContract {
  const SpamProviderContract._();

  static const String authoritySuffix = '.omnisim.spam';
  static const String checkPath = '/v1/check';
  static const String labelPath = '/v1/label';

  static const String colVerdict = 'verdict';
  static const String colLabel = 'label';
  static const String colScore = 'score';
  static const String colSource = 'source';

  static const String keyNumber = 'number';
  static const String keySimSlot = 'sim_slot';
  static const String keyVerdict = 'verdict';
  static const String keyLabel = 'label';
  static const String keyNote = 'note';
  static const String keyReporter = 'reporter';

  static const List<String> cursorColumns = <String>[
    colVerdict,
    colLabel,
    colScore,
    colSource,
  ];

  static String normalizeNumber(String raw) {
    final buffer = StringBuffer();
    for (final codeUnit in raw.codeUnits) {
      if ((codeUnit >= 48 && codeUnit <= 57) || codeUnit == 43) {
        buffer.writeCharCode(codeUnit);
      }
    }
    return buffer.toString();
  }
}

enum SpamVerdict {
  allow('allow'),
  silence('silence'),
  block('block'),
  unknown('unknown');

  const SpamVerdict(this.wireValue);
  final String wireValue;

  static SpamVerdict fromWire(String? raw) {
    switch (raw?.trim().toLowerCase()) {
      case 'allow':
      case 'whitelist':
      case 'safe':
        return SpamVerdict.allow;
      case 'silence':
      case 'mute':
        return SpamVerdict.silence;
      case 'block':
      case 'spam':
      case 'reject':
        return SpamVerdict.block;
      default:
        return SpamVerdict.unknown;
    }
  }
}

class SpamQueryRequest {
  const SpamQueryRequest({
    required this.number,
    this.simSlot,
  });

  final String number;
  final int? simSlot;
}

class SpamQueryResult {
  const SpamQueryResult({
    required this.verdict,
    this.label,
    this.score,
    this.source = 'yourcallyourrule',
  });

  final SpamVerdict verdict;
  final String? label;
  final int? score;
  final String source;

  factory SpamQueryResult.unknown({String source = 'yourcallyourrule'}) =>
      SpamQueryResult(verdict: SpamVerdict.unknown, score: 0, source: source);

  Map<String, Object?> toMap() => <String, Object?>{
        SpamProviderContract.colVerdict: verdict.wireValue,
        SpamProviderContract.colLabel: label,
        SpamProviderContract.colScore: score ?? 0,
        SpamProviderContract.colSource: source,
      };
}

class SpamLabelSubmission {
  const SpamLabelSubmission({
    required this.number,
    required this.verdict,
    this.label,
    this.note,
    this.simSlot,
    this.reporter = 'external',
  });

  final String number;
  final SpamVerdict verdict;
  final String? label;
  final String? note;
  final int? simSlot;
  final String reporter;

  factory SpamLabelSubmission.fromMap(Map<Object?, Object?> map) {
    final rawSim = map[SpamProviderContract.keySimSlot];
    final simSlot = rawSim is int
        ? rawSim
        : (rawSim is String ? int.tryParse(rawSim) : null);
    return SpamLabelSubmission(
      number: SpamProviderContract.normalizeNumber(
        map[SpamProviderContract.keyNumber]?.toString() ?? '',
      ),
      verdict: SpamVerdict.fromWire(
        map[SpamProviderContract.keyVerdict]?.toString(),
      ),
      label: map[SpamProviderContract.keyLabel]?.toString(),
      note: map[SpamProviderContract.keyNote]?.toString(),
      simSlot: simSlot,
      reporter: map[SpamProviderContract.keyReporter]?.toString() ?? 'external',
    );
  }
}
