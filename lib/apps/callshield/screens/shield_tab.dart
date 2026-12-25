import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/models/callshield_models.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/shield_orb.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/smart_preset_selector.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/stat_tile.dart';

/// Tab 1: Command Center with animated Shield Orb, Smart Presets, KPI row & quick actions.
class ShieldTab extends StatelessWidget {
  final bool shieldEnabled;
  final int protectionScore;
  final SmartPreset selectedPreset;
  final int blockedToday;
  final int activeRuleCount;
  final bool isMonthlySubscribed;
  final bool overlayEnabled;
  final ValueChanged<bool> onToggleShield;
  final ValueChanged<SmartPreset> onSelectPreset;
  final VoidCallback onOpenRules;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenUpgrade;
  final VoidCallback onQuickCheck;

  const ShieldTab({
    super.key,
    required this.shieldEnabled,
    required this.protectionScore,
    required this.selectedPreset,
    required this.blockedToday,
    required this.activeRuleCount,
    required this.isMonthlySubscribed,
    required this.overlayEnabled,
    required this.onToggleShield,
    required this.onSelectPreset,
    required this.onOpenRules,
    required this.onOpenSettings,
    required this.onOpenUpgrade,
    required this.onQuickCheck,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final statusAccent = shieldEnabled ? tokens.accent : tokens.warning;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // Hero Protection Command Card
        Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 18),
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: shieldEnabled
                  ? tokens.accent.withValues(alpha: 0.35)
                  : tokens.border,
              width: 1,
            ),
            gradient: RadialGradient(
              center: Alignment.topCenter,
              radius: 1.25,
              colors: [
                statusAccent.withValues(alpha: shieldEnabled ? 0.10 : 0.05),
                tokens.surface,
              ],
            ),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: statusAccent.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: statusAccent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          shieldEnabled ? 'LIVE DEFENSE' : 'PAUSED',
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: statusAccent,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Switch(
                    key: const Key('shield_master_switch'),
                    value: shieldEnabled,
                    onChanged: onToggleShield,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ShieldOrb(
                enabled: shieldEnabled,
                score: protectionScore,
                onTap: () => onToggleShield(!shieldEnabled),
              ),
              const SizedBox(height: 10),
              Text(
                shieldEnabled ? 'Protection Active' : 'Protection Paused',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: tokens.textPrimary,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                shieldEnabled
                    ? 'All quiet · Score $protectionScore / 100'
                    : 'Tap the shield or switch to resume screening',
                style: CallShieldColors.tabular(
                  theme.textTheme.bodyMedium?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // One-Tap Smart Presets
        SmartPresetSelector(
          selected: selectedPreset,
          enabled: shieldEnabled,
          onChanged: onSelectPreset,
        ),
        const SizedBox(height: 20),

        // Compact KPI Row
        Row(
          children: [
            Expanded(
              child: ShieldStatTile(
                label: 'Blocked Today',
                value: '$blockedToday',
                icon: Icons.block_rounded,
                iconColor: tokens.danger,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ShieldStatTile(
                label: 'Active Rules',
                value: '$activeRuleCount',
                icon: Icons.rule_folder_outlined,
                iconColor: tokens.accent,
                onTap: onOpenRules,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ShieldStatTile(
                label: 'Cloud Sync',
                value: isMonthlySubscribed ? 'LIVE' : 'PRO',
                icon: isMonthlySubscribed
                    ? Icons.cloud_done_outlined
                    : Icons.lock_outline_rounded,
                iconColor: isMonthlySubscribed ? tokens.accent : tokens.proGold,
                valueColor:
                    isMonthlySubscribed ? tokens.accent : tokens.proGold,
                onTap: isMonthlySubscribed ? onOpenSettings : onOpenUpgrade,
              ),
            ),
          ],
        ),
        const SizedBox(height: 22),

        // Quick Actions Grid
        Text(
          'Quick Actions',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: tokens.textPrimary,
            letterSpacing: 0.1,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.playlist_add_check_rounded,
                title: 'Block & Allow',
                subtitle: 'Trusted & blocked',
                accentColor: tokens.accent,
                onTap: onOpenRules,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.bedtime_outlined,
                title: 'Time Window',
                subtitle: 'Quiet hours',
                accentColor: tokens.accentSecondary,
                onTap: onOpenRules,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _QuickActionTile(
                icon: Icons.layers_outlined,
                title: 'Caller ID',
                subtitle: overlayEnabled ? 'Overlay on' : 'Overlay off',
                accentColor: tokens.accentSecondary,
                onTap: onOpenSettings,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _QuickActionTile(
                icon: Icons.health_and_safety_outlined,
                title: 'Quick Check',
                subtitle: 'Verify readiness',
                accentColor: tokens.safe,
                onTap: onQuickCheck,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color accentColor;
  final VoidCallback onTap;

  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accentColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);

    return Material(
      color: tokens.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: tokens.border, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 18, color: accentColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: tokens.textPrimary,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 1),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tokens.textMuted,
                        fontSize: 11,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
