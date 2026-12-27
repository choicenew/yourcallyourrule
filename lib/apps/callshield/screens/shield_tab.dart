import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/models/callshield_models.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/shield_orb.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/smart_preset_selector.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/stat_tile.dart';

/// Tab 1: Command Center with kinetic Shield Orb, Smart Presets, KPI row,
/// Weekly Peace-of-Mind summary, Expecting-a-Call temporary exemption, and quick actions.
class ShieldTab extends StatelessWidget {
  final bool shieldEnabled;
  final int protectionScore;
  final SmartPreset selectedPreset;
  final int blockedToday;
  final int weeklyBlocked;
  final int activeRuleCount;
  final int totalRules;
  final int? expectedCallMinutes;
  final bool isMonthlySubscribed;
  final bool overlayEnabled;
  final ValueChanged<bool> onToggleShield;
  final ValueChanged<SmartPreset> onSelectPreset;
  final ValueChanged<int?>? onSetExpectedCallMinutes;
  final VoidCallback onOpenRules;
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenUpgrade;
  final VoidCallback onQuickCheck;
  final VoidCallback? onShareWeeklyReceipt;

  const ShieldTab({
    super.key,
    required this.shieldEnabled,
    required this.protectionScore,
    required this.selectedPreset,
    required this.blockedToday,
    this.weeklyBlocked = 0,
    required this.activeRuleCount,
    this.totalRules = 4,
    this.expectedCallMinutes,
    required this.isMonthlySubscribed,
    required this.overlayEnabled,
    required this.onToggleShield,
    required this.onSelectPreset,
    this.onSetExpectedCallMinutes,
    required this.onOpenRules,
    required this.onOpenSettings,
    required this.onOpenUpgrade,
    required this.onQuickCheck,
    this.onShareWeeklyReceipt,
  });

  bool get _isExemptMode => shieldEnabled && expectedCallMinutes != null;

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final statusAccent = !shieldEnabled
        ? tokens.warning
        : (_isExemptMode ? tokens.accentSecondary : tokens.accent);
    final statusLabel = !shieldEnabled
        ? 'PAUSED'
        : (_isExemptMode ? 'EXEMPT MODE' : 'LIVE DEFENSE');

    final orbMetrics = [
      ShieldOrbMetric(value: '$protectionScore', label: 'SCORE'),
      ShieldOrbMetric(value: '$blockedToday', label: 'BLOCKED'),
      ShieldOrbMetric(value: '$activeRuleCount/$totalRules', label: 'RULES'),
      ShieldOrbMetric(
        value: isMonthlySubscribed ? 'SYNCED' : 'LOCAL',
        label: isMonthlySubscribed ? 'CLOUD' : 'ENGINE',
      ),
    ];

    final minutesSaved = weeklyBlocked * 2;
    final weeklyProgress = (weeklyBlocked / 20.0).clamp(0.0, 1.0);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        // Hero Protection Command Card (swipeable carousel with tasteful House Ad slide for Free users)
        _HeroCarousel(
          isPro: isMonthlySubscribed,
          onOpenUpgrade: onOpenUpgrade,
          heroCard: AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
            decoration: BoxDecoration(
              color: tokens.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: shieldEnabled
                    ? statusAccent.withValues(alpha: 0.38)
                    : tokens.border,
                width: 1,
              ),
              gradient: RadialGradient(
                center: Alignment.topCenter,
                radius: 1.3,
                colors: [
                  statusAccent.withValues(alpha: shieldEnabled ? 0.12 : 0.05),
                  tokens.surface,
                ],
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Row(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 240),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: statusAccent.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(999),
                        border: Border.all(
                          color: statusAccent.withValues(alpha: 0.28),
                        ),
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
                              boxShadow: [
                                if (shieldEnabled)
                                  BoxShadow(
                                    color: statusAccent.withValues(alpha: 0.55),
                                    blurRadius: 6,
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            statusLabel,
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
                  isExpectedCallMode: _isExemptMode,
                  metrics: orbMetrics,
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
                  !shieldEnabled
                      ? 'Tap the shield or switch to resume screening'
                      : (_isExemptMode
                          ? 'Unknown calls allowed · ${expectedCallMinutes}m'
                          : 'All quiet · Score $protectionScore / 100'),
                  style: CallShieldColors.tabular(
                    theme.textTheme.bodyMedium?.copyWith(
                      color: _isExemptMode
                          ? tokens.accentSecondary
                          : tokens.textSecondary,
                      fontWeight:
                          _isExemptMode ? FontWeight.w600 : FontWeight.w400,
                    ),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Expecting a Call (Temporary Exemption) — immediately accessible above the fold
        Container(
          key: const Key('expected_call_card'),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: _isExemptMode
                  ? tokens.accentSecondary.withValues(alpha: 0.45)
                  : tokens.border,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: tokens.accentSecondary.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      Icons.phone_callback_rounded,
                      size: 15,
                      color: tokens.accentSecondary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Expecting a Call',
                          style: theme.textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: tokens.textPrimary,
                          ),
                        ),
                        Text(
                          'Waiting for a delivery or important call?',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: tokens.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 6,
                children: [
                  _ExemptChip(
                    key: const Key('exempt_30_chip'),
                    label: '30 min',
                    selected: expectedCallMinutes == 30,
                    color: tokens.accentSecondary,
                    onTap: () => onSetExpectedCallMinutes?.call(30),
                  ),
                  _ExemptChip(
                    key: const Key('exempt_60_chip'),
                    label: '60 min',
                    selected: expectedCallMinutes == 60,
                    color: tokens.accentSecondary,
                    onTap: () => onSetExpectedCallMinutes?.call(60),
                  ),
                  _ExemptChip(
                    key: const Key('exempt_off_chip'),
                    label: 'Off',
                    selected: expectedCallMinutes == null,
                    color: tokens.textSecondary,
                    onTap: () => onSetExpectedCallMinutes?.call(null),
                  ),
                ],
              ),
              if (_isExemptMode) ...[
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.accentSecondary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.schedule_rounded,
                        size: 13,
                        color: tokens.accentSecondary,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        'Unknown calls allowed · ${expectedCallMinutes}m',
                        style: CallShieldColors.tabular(
                          TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: tokens.accentSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),

        // One-Tap Smart Presets
        SmartPresetSelector(
          selected: selectedPreset,
          enabled: shieldEnabled,
          isPro: isMonthlySubscribed,
          onChanged: onSelectPreset,
        ),
        const SizedBox(height: 16),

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
        const SizedBox(height: 12),

        // Weekly Peace-of-Mind Summary Bar
        Container(
          key: const Key('weekly_peace_of_mind_card'),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: tokens.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.insights_rounded,
                    size: 16,
                    color: tokens.accent,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Weekly Peace-of-Mind',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.labelLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: tokens.textPrimary,
                      ),
                    ),
                  ),
                  Text(
                    '~$minutesSaved min saved',
                    style: CallShieldColors.tabular(
                      theme.textTheme.labelSmall?.copyWith(
                        color: tokens.accent,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  if (onShareWeeklyReceipt != null) ...[
                    const SizedBox(width: 4),
                    IconButton(
                      key: const Key('weekly_receipt_share_button'),
                      tooltip: 'Share weekly report',
                      onPressed: onShareWeeklyReceipt,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(
                        minWidth: 28,
                        minHeight: 28,
                      ),
                      icon: Icon(
                        Icons.ios_share_rounded,
                        size: 16,
                        color: tokens.textSecondary,
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(999),
                child: LinearProgressIndicator(
                  value: weeklyProgress,
                  minHeight: 5,
                  backgroundColor: tokens.surfaceElevated,
                  valueColor: AlwaysStoppedAnimation<Color>(tokens.accent),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '$weeklyBlocked ${weeklyBlocked == 1 ? 'call' : 'calls'} blocked this week',
                style: CallShieldColors.tabular(
                  theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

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

class _ExemptChip extends StatelessWidget {
  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const _ExemptChip({
    super.key,
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected
              ? color.withValues(alpha: 0.14)
              : tokens.surfaceElevated,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected ? color.withValues(alpha: 0.55) : tokens.border,
          ),
        ),
        child: Text(
          label,
          style: CallShieldColors.tabular(
            TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? color : tokens.textSecondary,
            ),
          ),
        ),
      ),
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

class _HeroCarousel extends StatefulWidget {
  final bool isPro;
  final Widget heroCard;
  final VoidCallback onOpenUpgrade;

  const _HeroCarousel({
    required this.isPro,
    required this.heroCard,
    required this.onOpenUpgrade,
  });

  @override
  State<_HeroCarousel> createState() => _HeroCarouselState();
}

class _HeroCarouselState extends State<_HeroCarousel> {
  final PageController _pageController = PageController();
  int _pageIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isPro) {
      return widget.heroCard;
    }

    final tokens = context.shieldColors;
    final theme = Theme.of(context);

    final sponsorCard = Container(
      key: const Key('hero_house_ad_card'),
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: tokens.proGold.withValues(alpha: 0.45),
          width: 1,
        ),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            tokens.proGold.withValues(alpha: 0.14),
            tokens.surface,
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: tokens.proGoldSurface,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: tokens.proGold.withValues(alpha: 0.4),
              ),
            ),
            child: Text(
              'SPONSORED · PYRO CALL SHIELD',
              style: theme.textTheme.labelSmall?.copyWith(
                color: tokens.proGold,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
              ),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: tokens.proGoldSurface,
              shape: BoxShape.circle,
              border: Border.all(
                color: tokens.proGold.withValues(alpha: 0.45),
              ),
            ),
            child: Icon(
              Icons.workspace_premium_rounded,
              size: 36,
              color: tokens.proGold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Go Ad-Free & Custom DIY',
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: tokens.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            'Unlock custom presets, encrypted Cloud Sync, and zero ads with Monthly Pro.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tokens.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: widget.onOpenUpgrade,
            style: FilledButton.styleFrom(
              backgroundColor: tokens.proGold,
              foregroundColor: const Color(0xFF1A1405),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              'Explore Monthly Pro',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    return Column(
      children: [
        SizedBox(
          height: 404,
          child: PageView(
            controller: _pageController,
            onPageChanged: (idx) => setState(() => _pageIndex = idx),
            children: [
              widget.heroCard,
              sponsorCard,
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(2, (idx) {
            final active = _pageIndex == idx;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 18 : 6,
              height: 5,
              decoration: BoxDecoration(
                color: active
                    ? (idx == 1 ? tokens.proGold : tokens.accent)
                    : tokens.borderStrong,
                borderRadius: BorderRadius.circular(999),
              ),
            );
          }),
        ),
      ],
    );
  }
}
