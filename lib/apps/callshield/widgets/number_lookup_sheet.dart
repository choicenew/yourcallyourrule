import 'package:dlibphonenumber/dlibphonenumber.dart' as dlib;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pyro_phone_caller_identity_protocol/pyro_phone_caller_identity_protocol.dart';
import 'package:pyro_phone_rules_protocol/pyro_phone_rules_protocol.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';
import 'package:yourcallyourrule/features/phone_caller_identity/services/caller_identity_service.dart';

/// Opens a calm, effortless phone number lookup modal backed by [callerIdentityServiceProvider].
Future<void> showNumberLookupSheet(
  BuildContext context, {
  required void Function(String number, String actionType) onAddRule,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => _NumberLookupSheet(onAddRule: onAddRule),
  );
}

class _NumberLookupSheet extends ConsumerStatefulWidget {
  final void Function(String number, String actionType) onAddRule;

  const _NumberLookupSheet({required this.onAddRule});

  @override
  ConsumerState<_NumberLookupSheet> createState() => _NumberLookupSheetState();
}

class _NumberLookupSheetState extends ConsumerState<_NumberLookupSheet> {
  final _controller = TextEditingController();
  bool _isChecking = false;
  CallerIdData? _result;
  String? _checkedNumber;
  String? _errorMessage;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _lookup() async {
    final raw = _controller.text.trim();
    if (raw.isEmpty) return;

    setState(() {
      _isChecking = true;
      _errorMessage = null;
      _checkedNumber = raw;
      _result = null;
    });

    try {
      final service = ref.read(callerIdentityServiceProvider);
      final data = await service
          .getCallerId(raw, dlib.Locale.english)
          .timeout(const Duration(seconds: 6));
      if (!mounted) return;
      setState(() {
        _result = data;
        _isChecking = false;
      });
    } catch (e) {
      debugPrint('CallShield number lookup fallback: $e');
      if (!mounted) return;
      setState(() {
        _result = CallerIdData(phoneNumber: raw);
        _errorMessage = 'Offline lookup fallback · showing local status.';
        _isChecking = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: tokens.accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.search_rounded,
                    color: tokens.accent,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Look Up Number',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: tokens.textPrimary,
                        ),
                      ),
                      Text(
                        'Check caller identity & spam reports instantly',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('lookup_phone_input'),
                    controller: _controller,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.search,
                    onSubmitted: (_) => _lookup(),
                    decoration: InputDecoration(
                      hintText: 'Enter phone number',
                      prefixIcon: Icon(
                        Icons.phone_outlined,
                        size: 18,
                        color: tokens.textMuted,
                      ),
                      isDense: true,
                      filled: true,
                      fillColor: tokens.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: tokens.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: tokens.border),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: tokens.accent),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  key: const Key('lookup_submit_button'),
                  onPressed: _isChecking ? null : _lookup,
                  style: FilledButton.styleFrom(
                    backgroundColor: tokens.accent,
                    foregroundColor: theme.brightness == Brightness.dark
                        ? const Color(0xFF041411)
                        : Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text(
                    'Check',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            if (_isChecking) ...[
              const SizedBox(height: 20),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: tokens.accent,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      'Checking caller reputation...',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ] else if (_result != null) ...[
              const SizedBox(height: 16),
              _LookupResultCard(
                result: _result!,
                fallbackNumber: _checkedNumber ?? _result!.phoneNumber,
                errorNote: _errorMessage,
                onBlock: () {
                  widget.onAddRule(
                    _result!.phoneNumber,
                    PhoneRuleEntity.actionBlock,
                  );
                  Navigator.of(context).pop();
                },
                onAllow: () {
                  widget.onAddRule(
                    _result!.phoneNumber,
                    PhoneRuleEntity.actionAllow,
                  );
                  Navigator.of(context).pop();
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _LookupResultCard extends StatelessWidget {
  final CallerIdData result;
  final String fallbackNumber;
  final String? errorNote;
  final VoidCallback onBlock;
  final VoidCallback onAllow;

  const _LookupResultCard({
    required this.result,
    required this.fallbackNumber,
    this.errorNote,
    required this.onBlock,
    required this.onAllow,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final displayNumber =
        result.phoneNumber.isNotEmpty ? result.phoneNumber : fallbackNumber;
    final displayName =
        (result.name != null && result.name!.trim().isNotEmpty)
            ? result.name!.trim()
            : 'Unknown Caller';
    final metaParts = <String>[
      if (result.region != null && result.region!.trim().isNotEmpty)
        result.region!.trim(),
      if (result.carrier != null && result.carrier!.trim().isNotEmpty)
        result.carrier!.trim(),
      if (result.countryName != null && result.countryName!.trim().isNotEmpty)
        result.countryName!.trim(),
    ];
    final hasSpamLabels = result.labels.isNotEmpty;
    final totalReports = result.localCount + result.remoteCount;
    final statusColor =
        hasSpamLabels || totalReports > 0 ? tokens.danger : tokens.safe;

    return Container(
      key: const Key('lookup_result_card'),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: tokens.surfaceElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  hasSpamLabels || totalReports > 0
                      ? Icons.warning_amber_rounded
                      : Icons.verified_user_outlined,
                  color: statusColor,
                  size: 20,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      displayName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: tokens.textPrimary,
                      ),
                    ),
                    Text(
                      displayNumber,
                      style: CallShieldColors.tabular(
                        theme.textTheme.bodySmall?.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (metaParts.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              metaParts.join(' · '),
              style: theme.textTheme.bodySmall?.copyWith(
                color: tokens.textSecondary,
              ),
            ),
          ],
          const SizedBox(height: 10),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              if (hasSpamLabels)
                ...result.labels.map(
                  (label) => _StatusPill(
                    label: label,
                    color: tokens.danger,
                  ),
                )
              else
                _StatusPill(
                  label: 'No spam reports',
                  color: tokens.safe,
                ),
              _StatusPill(
                label: 'Local ${result.localCount}',
                color: tokens.textSecondary,
              ),
              _StatusPill(
                label: 'Remote ${result.remoteCount}',
                color: tokens.textSecondary,
              ),
            ],
          ),
          if (errorNote != null) ...[
            const SizedBox(height: 8),
            Text(
              errorNote!,
              style: theme.textTheme.labelSmall?.copyWith(
                color: tokens.textMuted,
              ),
            ),
          ],
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  key: const Key('lookup_allow_button'),
                  onPressed: onAllow,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: tokens.safe,
                    side: BorderSide(color: tokens.safe.withValues(alpha: 0.45)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.check_circle_outline, size: 16),
                  label: const Text('Allow'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  key: const Key('lookup_block_button'),
                  onPressed: onBlock,
                  style: FilledButton.styleFrom(
                    backgroundColor: tokens.danger,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.block_rounded, size: 16),
                  label: const Text('Block'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: CallShieldColors.tabular(
          TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ),
    );
  }
}
