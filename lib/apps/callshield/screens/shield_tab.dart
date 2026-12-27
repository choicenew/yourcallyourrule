import 'package:material_ui/material_ui.dart';
import 'package:pyro_house_ads/pyro_house_ads.dart';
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
        // Hero Protection Command Card (4 value slides + tasteful House Ad slide for Free users)
        _HeroCarousel(
          isPro: isMonthlySubscribed,
          blockedToday: blockedToday,
          weeklyBlocked: weeklyBlocked,
          activeRuleCount: activeRuleCount,
          totalRules: totalRules,
          protectionScore: protectionScore,
          presetLabel: selectedPreset.label,
          shieldEnabled: shieldEnabled,
          onOpenRules: onOpenRules,
          onShareWeeklyReceipt: onShareWeeklyReceipt,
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
  final int blockedToday;
  final int weeklyBlocked;
  final int activeRuleCount;
  final int totalRules;
  final int protectionScore;
  final String presetLabel;
  final bool shieldEnabled;
  final VoidCallback onOpenRules;
  final VoidCallback? onShareWeeklyReceipt;
  final Widget heroCard;
  final VoidCallback onOpenUpgrade;

  const _HeroCarousel({
    required this.isPro,
    required this.blockedToday,
    required this.weeklyBlocked,
    required this.activeRuleCount,
    required this.totalRules,
    required this.protectionScore,
    required this.presetLabel,
    required this.shieldEnabled,
    required this.onOpenRules,
    this.onShareWeeklyReceipt,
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

  Widget _slideShell({
    required Key key,
    required BuildContext context,
    required Color accent,
    required String badge,
    required Widget child,
  }) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    return Container(
      key: key,
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 20),
      decoration: BoxDecoration(
        color: tokens.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: accent.withValues(alpha: 0.38),
          width: 1,
        ),
        gradient: RadialGradient(
          center: Alignment.topRight,
          radius: 1.4,
          colors: [
            accent.withValues(alpha: 0.12),
            tokens.surface,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: accent.withValues(alpha: 0.32)),
            ),
            child: Text(
              badge,
              style: theme.textTheme.labelSmall?.copyWith(
                color: accent,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(child: child),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final minutesSaved = widget.weeklyBlocked * 2;
    final ruleRatio = widget.totalRules > 0
        ? (widget.activeRuleCount / widget.totalRules).clamp(0.0, 1.0)
        : 0.0;
    final weeklyProgress = (widget.weeklyBlocked / 20.0).clamp(0.0, 1.0);

    // Slide 2: Today's Defense
    final todayCard = _slideShell(
      key: const Key('hero_today_card'),
      context: context,
      accent: tokens.danger,
      badge: "TODAY'S DEFENSE",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '${widget.blockedToday}',
                style: CallShieldColors.tabular(
                  theme.textTheme.displayMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: tokens.textPrimary,
                    height: 1.0,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  widget.blockedToday == 1 ? 'call blocked' : 'calls blocked',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: tokens.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            widget.shieldEnabled
                ? 'Active screening is keeping unwanted callers out today.'
                : 'Protection is paused. Resume on slide 1 anytime.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tokens.textSecondary,
            ),
          ),
          const SizedBox(height: 22),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _MiniMetricPill(
                label: 'Score',
                value: '${widget.protectionScore}/100',
                accent: tokens.accent,
              ),
              _MiniMetricPill(
                label: 'Preset',
                value: widget.presetLabel,
                accent: tokens.accentSecondary,
              ),
            ],
          ),
        ],
      ),
    );

    // Slide 3: Rules Snapshot
    final rulesCard = _slideShell(
      key: const Key('hero_rules_card'),
      context: context,
      accent: tokens.accentSecondary,
      badge: 'RULES SNAPSHOT',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '${widget.activeRuleCount} of ${widget.totalRules} layers active',
            style: CallShieldColors.tabular(
              theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: tokens.textPrimary,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Spam lookup, repeat-call windows, frequency guard & dual-SIM screening.',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tokens.textSecondary,
            ),
          ),
          const SizedBox(height: 18),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: ruleRatio,
              minHeight: 7,
              backgroundColor: tokens.surfaceElevated,
              valueColor: AlwaysStoppedAnimation<Color>(tokens.accentSecondary),
            ),
          ),
          const SizedBox(height: 20),
          OutlinedButton.icon(
            onPressed: widget.onOpenRules,
            icon: const Icon(Icons.rule_rounded, size: 18),
            label: const Text('Manage Rules'),
            style: OutlinedButton.styleFrom(
              foregroundColor: tokens.accentSecondary,
              side: BorderSide(
                color: tokens.accentSecondary.withValues(alpha: 0.45),
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );

    // Slide 4: Weekly Peace-of-Mind
    final weeklyCard = _slideShell(
      key: const Key('hero_weekly_card'),
      context: context,
      accent: tokens.accent,
      badge: 'WEEKLY PEACE-OF-MIND',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '~$minutesSaved min saved',
            style: CallShieldColors.tabular(
              theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: tokens.accent,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${widget.weeklyBlocked} unwanted ${widget.weeklyBlocked == 1 ? 'call' : 'calls'} blocked this week.',
            style: CallShieldColors.tabular(
              theme.textTheme.bodyMedium?.copyWith(
                color: tokens.textSecondary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: weeklyProgress,
              minHeight: 7,
              backgroundColor: tokens.surfaceElevated,
              valueColor: AlwaysStoppedAnimation<Color>(tokens.accent),
            ),
          ),
          const SizedBox(height: 20),
          if (widget.onShareWeeklyReceipt != null)
            FilledButton.icon(
              onPressed: widget.onShareWeeklyReceipt,
              icon: const Icon(Icons.ios_share_rounded, size: 17),
              label: const Text('Share Weekly Receipt'),
              style: FilledButton.styleFrom(
                backgroundColor: tokens.accent,
                foregroundColor: const Color(0xFF041410),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
        ],
      ),
    );

    // Slide 5 (Free only): restrained native-styled House Ad / Upgrade slide
    final houseDecision = !widget.isPro
        ? defaultHouseAdsManager.scheduler?.selectNextAd(
            userState: defaultHouseAdsManager.currentUserState,
          )
        : null;
    final houseItem = houseDecision?.item;
    final houseBadge = houseItem?.badgeText != null
        ? 'SPONSORED · ${houseItem!.badgeText!.toUpperCase()}'
        : 'SPONSORED · PYRO CALL SHIELD';
    final houseTitle = houseItem?.defaultTitle ?? 'Go Ad-Free & Custom DIY';
    final houseDesc = houseItem?.defaultDesc ??
        'Unlock custom presets, encrypted Cloud Sync, and zero ads with Monthly Pro.';
    final houseIcon = houseItem?.icon ?? Icons.workspace_premium_rounded;
    final houseCta =
        houseDecision == null || houseDecision.isPrimary ? 'Explore Monthly Pro' : 'Learn More';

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
              houseBadge,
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
              houseIcon,
              size: 36,
              color: tokens.proGold,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            houseTitle,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: tokens.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 6),
          Text(
            houseDesc,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: tokens.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 18),
          FilledButton(
            onPressed: () {
              if (houseDecision != null && !houseDecision.isPrimary) {
                defaultHouseAdsManager.handleAdAction(context, houseDecision);
              } else {
                widget.onOpenUpgrade();
              }
            },
            style: FilledButton.styleFrom(
              backgroundColor: tokens.proGold,
              foregroundColor: const Color(0xFF1A1405),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: Text(
              houseCta,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );

    final slides = <Widget>[
      widget.heroCard,
      todayCard,
      rulesCard,
      weeklyCard,
      if (!widget.isPro) sponsorCard,
    ];

    return Column(
      children: [
        SizedBox(
          height: 404,
          child: PageView(
            controller: _pageController,
            onPageChanged: (idx) => setState(() => _pageIndex = idx),
            children: slides,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(slides.length, (idx) {
            final active = _pageIndex == idx;
            final isSponsorSlide = !widget.isPro && idx == slides.length - 1;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: active ? 18 : 6,
              height: 5,
              decoration: BoxDecoration(
                color: active
                    ? (isSponsorSlide ? tokens.proGold : tokens.accent)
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

class _MiniMetricPill extends StatelessWidget {
  final String label;
  final String value;
  final Color accent;

  const _MiniMetricPill({
    required this.label,
    required this.value,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: tokens.surfaceElevated,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: tokens.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label: ',
            style: TextStyle(fontSize: 12, color: tokens.textMuted),
          ),
          Text(
            value,
            style: CallShieldColors.tabular(
              TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
