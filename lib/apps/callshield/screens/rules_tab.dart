import 'package:material_ui/material_ui.dart';
import 'package:pyro_phone_rules_protocol/pyro_phone_rules_protocol.dart';
import 'package:yourcallyourrule/apps/callshield/models/callshield_models.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// Tab 2: Plain-language smart screening rules backed by shared Riverpod configs.
class RulesTab extends StatelessWidget {
  final SmartPreset selectedPreset;
  final bool remoteFilterEnabled;
  final bool timeInterceptionEnabled;
  final int timeWindowMinutes;
  final bool countFilterEnabled;
  final int frequencyThreshold;
  final bool simRulesEnabled;
  final SimPolicy simPolicy;
  final List<PhoneRuleEntity> blockRules;
  final List<PhoneRuleEntity> allowRules;
  final ValueChanged<bool> onRemoteFilterChanged;
  final ValueChanged<bool> onTimeInterceptionChanged;
  final ValueChanged<int> onTimeWindowMinutesChanged;
  final ValueChanged<bool> onCountFilterChanged;
  final ValueChanged<int> onFrequencyThresholdChanged;
  final ValueChanged<bool> onSimRulesChanged;
  final ValueChanged<SimPolicy> onSimPolicyChanged;
  final void Function(String number, String actionType) onAddRule;
  final ValueChanged<String> onDeleteRule;

  const RulesTab({
    super.key,
    required this.selectedPreset,
    required this.remoteFilterEnabled,
    required this.timeInterceptionEnabled,
    required this.timeWindowMinutes,
    required this.countFilterEnabled,
    required this.frequencyThreshold,
    required this.simRulesEnabled,
    required this.simPolicy,
    required this.blockRules,
    required this.allowRules,
    required this.onRemoteFilterChanged,
    required this.onTimeInterceptionChanged,
    required this.onTimeWindowMinutesChanged,
    required this.onCountFilterChanged,
    required this.onFrequencyThresholdChanged,
    required this.onSimRulesChanged,
    required this.onSimPolicyChanged,
    required this.onAddRule,
    required this.onDeleteRule,
  });

  int get _activeCount {
    var count = 0;
    if (remoteFilterEnabled) count++;
    if (timeInterceptionEnabled) count++;
    if (countFilterEnabled) count++;
    if (simRulesEnabled) count++;
    return count;
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final sliderValue = frequencyThreshold.clamp(2, 10).toDouble();

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Screening Rules',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: tokens.textPrimary,
                  letterSpacing: -0.4,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: tokens.accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: tokens.accent.withValues(alpha: 0.35),
                ),
              ),
              child: Text(
                '$_activeCount / 4 ON',
                style: CallShieldColors.tabular(
                  theme.textTheme.labelSmall?.copyWith(
                    color: tokens.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Core screening runs 100% locally — zero cloud required.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: tokens.textSecondary,
          ),
        ),
        const SizedBox(height: 16),

        // Rules Card
        Container(
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: tokens.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              _RuleSwitchRow(
                icon: Icons.public_rounded,
                iconColor: tokens.accent,
                title: 'Remote Spam Lookup',
                subtitle: 'Flag known spam & scam callers instantly',
                value: remoteFilterEnabled,
                onChanged: onRemoteFilterChanged,
              ),
              Divider(height: 1, color: tokens.border),
              _RuleSwitchRow(
                icon: Icons.bedtime_outlined,
                iconColor: tokens.accentSecondary,
                title: 'Time Window Filter',
                subtitle: 'Intercept repeat unknown calls within window',
                value: timeInterceptionEnabled,
                onChanged: onTimeInterceptionChanged,
                extra: timeInterceptionEnabled
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: kTimeWindowMinuteOptions.map((minutes) {
                              final active = minutes == timeWindowMinutes;
                              return _InlinePillOption(
                                label: formatTimeWindow(minutes),
                                selected: active,
                                onTap: () => onTimeWindowMinutesChanged(minutes),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Blocks repeat unknown calls within $timeWindowMinutes min',
                            style: CallShieldColors.tabular(
                              theme.textTheme.labelSmall?.copyWith(
                                color: tokens.textMuted,
                              ),
                            ),
                          ),
                        ],
                      )
                    : null,
              ),
              Divider(height: 1, color: tokens.border),
              _RuleSwitchRow(
                icon: Icons.repeat_rounded,
                iconColor: tokens.warning,
                title: 'Call Frequency Filter',
                subtitle: 'Block rapid repeat dialers & robocalls',
                value: countFilterEnabled,
                onChanged: onCountFilterChanged,
                extra: countFilterEnabled
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              _InlinePillOption(
                                key: const Key('freq_preset_gentle'),
                                label: 'Gentle',
                                selected: frequencyThreshold == 7,
                                onTap: () => onFrequencyThresholdChanged(7),
                              ),
                              _InlinePillOption(
                                key: const Key('freq_preset_balanced'),
                                label: 'Balanced',
                                selected: frequencyThreshold == 5,
                                onTap: () => onFrequencyThresholdChanged(5),
                              ),
                              _InlinePillOption(
                                key: const Key('freq_preset_strict'),
                                label: 'Strict',
                                selected: frequencyThreshold == 2,
                                onTap: () => onFrequencyThresholdChanged(2),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Trigger threshold',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: tokens.textSecondary,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                '$frequencyThreshold reports',
                                style: CallShieldColors.tabular(
                                  theme.textTheme.labelSmall?.copyWith(
                                    color: tokens.accent,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SliderTheme(
                            data: SliderTheme.of(context).copyWith(
                              activeTrackColor: tokens.accent,
                              thumbColor: tokens.accent,
                              inactiveTrackColor: tokens.borderStrong,
                              trackHeight: 3,
                            ),
                            child: Slider(
                              value: sliderValue,
                              min: 2,
                              max: 10,
                              divisions: 8,
                              onChanged: (v) =>
                                  onFrequencyThresholdChanged(v.round()),
                            ),
                          ),
                        ],
                      )
                    : null,
              ),
              Divider(height: 1, color: tokens.border),
              _RuleSwitchRow(
                icon: Icons.sim_card_outlined,
                iconColor: tokens.safe,
                title: 'Dual-SIM Slot Policies',
                subtitle: 'Apply separate screening rules per SIM',
                value: simRulesEnabled,
                onChanged: onSimRulesChanged,
                extra: simRulesEnabled
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: SimPolicy.values.map((policy) {
                              final active = policy == simPolicy;
                              final label = policy == SimPolicy.both
                                  ? 'Both SIMs'
                                  : policy.label;
                              return _InlinePillOption(
                                label: label,
                                selected: active,
                                onTap: () => onSimPolicyChanged(policy),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            simPolicy == SimPolicy.both
                                ? 'Both SIM 1 and SIM 2 are protected'
                                : (simPolicy == SimPolicy.sim1
                                    ? 'Only SIM 1 is screened'
                                    : 'Only SIM 2 is screened'),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: tokens.textMuted,
                            ),
                          ),
                        ],
                      )
                    : null,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Block & Allow Lists Card
        Material(
          color: tokens.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: tokens.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => _showListsSheet(context),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: tokens.accent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      Icons.playlist_add_check_rounded,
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
                          'Block & Allow Lists',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: tokens.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Wrap(
                          spacing: 8,
                          runSpacing: 4,
                          children: [
                            _CountPill(
                              label: 'Blocklist ${blockRules.length}',
                              color: tokens.danger,
                            ),
                            _CountPill(
                              label: 'Allowlist ${allowRules.length}',
                              color: tokens.safe,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right_rounded, color: tokens.textMuted),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Subtle preset hint
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: tokens.surfaceElevated,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: tokens.border),
          ),
          child: Row(
            children: [
              Icon(selectedPreset.icon, size: 16, color: tokens.accent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Preset: ${selectedPreset.label} · Adjust any rule anytime.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showListsSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => _BlockAllowSheet(
        blockRules: blockRules,
        allowRules: allowRules,
        onAddRule: onAddRule,
        onDeleteRule: onDeleteRule,
      ),
    );
  }
}

class _RuleSwitchRow extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget? extra;

  const _RuleSwitchRow({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    this.extra,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withValues(alpha: value ? 0.14 : 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color: value ? iconColor : tokens.textMuted,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: tokens.textPrimary,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 1.5,
                          ),
                          decoration: BoxDecoration(
                            color: value
                                ? tokens.accent.withValues(alpha: 0.14)
                                : tokens.surfaceElevated,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            value ? 'ON' : 'OFF',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                              color: value ? tokens.accent : tokens.textMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(value: value, onChanged: onChanged),
            ],
          ),
          if (extra != null) ...[
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(left: 46, right: 6),
              child: extra!,
            ),
          ],
        ],
      ),
    );
  }
}

class _InlinePillOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _InlinePillOption({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? tokens.accent.withValues(alpha: 0.14)
              : tokens.surfaceElevated,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected
                ? tokens.accent.withValues(alpha: 0.55)
                : tokens.border,
          ),
        ),
        child: Text(
          label,
          style: CallShieldColors.tabular(
            TextStyle(
              fontSize: 11,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? tokens.accent : tokens.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _CountPill extends StatelessWidget {
  final String label;
  final Color color;

  const _CountPill({required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: CallShieldColors.tabular(
          TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      ),
    );
  }
}

class _BlockAllowSheet extends StatefulWidget {
  final List<PhoneRuleEntity> blockRules;
  final List<PhoneRuleEntity> allowRules;
  final void Function(String number, String actionType) onAddRule;
  final ValueChanged<String> onDeleteRule;

  const _BlockAllowSheet({
    required this.blockRules,
    required this.allowRules,
    required this.onAddRule,
    required this.onDeleteRule,
  });

  @override
  State<_BlockAllowSheet> createState() => _BlockAllowSheetState();
}

class _BlockAllowSheetState extends State<_BlockAllowSheet> {
  final _controller = TextEditingController();
  bool _showBlock = true;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final items = _showBlock ? widget.blockRules : widget.allowRules;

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
            Text(
              'Block & Allow Lists',
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: tokens.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _InlinePillOption(
                    label: 'Blocklist (${widget.blockRules.length})',
                    selected: _showBlock,
                    onTap: () => setState(() => _showBlock = true),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _InlinePillOption(
                    label: 'Allowlist (${widget.allowRules.length})',
                    selected: !_showBlock,
                    onTap: () => setState(() => _showBlock = false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      hintText: 'Add number or prefix',
                      isDense: true,
                      filled: true,
                      fillColor: tokens.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: tokens.border),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  onPressed: () {
                    final value = _controller.text.trim();
                    if (value.isEmpty) return;
                    widget.onAddRule(
                      value,
                      _showBlock
                          ? PhoneRuleEntity.actionBlock
                          : PhoneRuleEntity.actionAllow,
                    );
                    _controller.clear();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Add'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: Text(
                    'No numbers in this list yet.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: tokens.textMuted,
                    ),
                  ),
                ),
              )
            else
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 200),
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: items.length,
                  separatorBuilder: (_, _) =>
                      Divider(height: 1, color: tokens.border),
                  itemBuilder: (_, index) {
                    final rule = items[index];
                    return ListTile(
                      dense: true,
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        rule.phoneNumber,
                        style: CallShieldColors.tabular(
                          theme.textTheme.bodyMedium?.copyWith(
                            color: tokens.textPrimary,
                          ),
                        ),
                      ),
                      subtitle: rule.name.isNotEmpty &&
                              rule.name != rule.phoneNumber
                          ? Text(
                              rule.name,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: tokens.textSecondary,
                              ),
                            )
                          : null,
                      trailing: IconButton(
                        icon: Icon(
                          Icons.close_rounded,
                          size: 18,
                          color: tokens.textMuted,
                        ),
                        onPressed: () {
                          widget.onDeleteRule(rule.id);
                          Navigator.of(context).pop();
                        },
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
