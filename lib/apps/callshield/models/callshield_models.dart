import 'package:material_ui/material_ui.dart';
import 'package:pyro_phone_call_history_protocol/pyro_phone_call_history_protocol.dart';

/// One-tap Smart Protection Presets that configure underlying shared rules effortlessly.
enum SmartPreset {
  balanced(
    label: 'Balanced',
    summary: 'Spam lookup, 30-min repeat window & dual-SIM guard.',
    icon: Icons.shield_outlined,
  ),
  strict(
    label: 'Strict',
    summary: 'All defenses active including aggressive count guard.',
    icon: Icons.gpp_good_outlined,
  ),
  quietFocus(
    label: 'Quiet Focus',
    summary: 'Extended 60-min window with count guard enabled.',
    icon: Icons.bedtime_outlined,
  ),
  custom(
    label: 'Custom',
    summary: 'Your personalized defense rules & thresholds (Pro).',
    icon: Icons.tune_rounded,
  );

  final String label;
  final String summary;
  final IconData icon;

  const SmartPreset({
    required this.label,
    required this.summary,
    required this.icon,
  });
}

/// Dual-SIM screening policy selector.
enum SimPolicy {
  both('Both'),
  sim1('SIM 1'),
  sim2('SIM 2');

  final String label;
  const SimPolicy(this.label);
}

/// Activity history filter segments.
enum CallActivityFilter {
  all('All'),
  blocked('Blocked'),
  allowed('Allowed');

  final String label;
  const CallActivityFilter(this.label);
}

/// Supported time-window interception durations (in minutes).
const List<int> kTimeWindowMinuteOptions = [15, 30, 60];

String formatTimeWindow(int minutes) => '$minutes min';

/// Matches blocked/rejected/silenced semantics from HomeStatsService.
bool isCallLogBlocked(CallLogEntry entry) {
  final type = entry.callType.toLowerCase().trim();
  return type == 'blocked' || type == 'rejected' || type == 'silenced';
}

/// Formats an epoch millisecond timestamp cleanly using tabular-friendly digits.
String formatCallTimestamp(int? epochMs) {
  if (epochMs == null) return 'Recent';
  final dt = DateTime.fromMillisecondsSinceEpoch(epochMs);
  final now = DateTime.now();
  final hh = dt.hour.toString().padLeft(2, '0');
  final mm = dt.minute.toString().padLeft(2, '0');
  if (dt.year == now.year && dt.month == now.month && dt.day == now.day) {
    return '$hh:$mm';
  }
  final mo = dt.month.toString().padLeft(2, '0');
  final day = dt.day.toString().padLeft(2, '0');
  return '$mo/$day $hh:$mm';
}

/// Computes the calm 0–100 protection score from active shield configuration.
int computeProtectionScore({
  required bool shieldEnabled,
  required bool remoteFilterEnabled,
  required bool timeInterceptionEnabled,
  required bool countFilterEnabled,
  required bool simRulesEnabled,
  required bool isMonthlySubscribed,
}) {
  if (!shieldEnabled) return 0;
  var score = 46;
  if (remoteFilterEnabled) score += 18;
  if (timeInterceptionEnabled) score += 12;
  if (countFilterEnabled) score += 12;
  if (simRulesEnabled) score += 7;
  if (isMonthlySubscribed) score += 5;
  return score.clamp(0, 100);
}
