import 'package:material_ui/material_ui.dart';
import 'package:pyro_ads_hub/pyro_ads_hub.dart';
import 'package:pyro_ads_protocol/pyro_ads_protocol.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// Refined gold PRO pill badge for subscribed users.
class ProBadge extends StatelessWidget {
  final String label;
  const ProBadge({super.key, this.label = 'PRO'});

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: tokens.proGoldSurface,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: tokens.proGold.withValues(alpha: 0.55),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_awesome, size: 13, color: tokens.proGold),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.8,
              color: tokens.proGold,
            ),
          ),
        ],
      ),
    );
  }
}

/// Subtle, calm ad strip shown directly above the bottom NavigationBar on Free tier.
class AdBannerStrip extends StatelessWidget {
  final VoidCallback onUpgradeTap;

  const AdBannerStrip({
    super.key,
    required this.onUpgradeTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final hasLiveAdapter =
        defaultAdsHub.arbitrator.resolveAvailableAdapter(AdTrafficTier.tier1) !=
            null;

    if (hasLiveAdapter) {
      return Container(
        key: const Key('callshield_ad_banner'),
        width: double.infinity,
        decoration: BoxDecoration(
          color: tokens.surfaceElevated,
          border: Border(
            top: BorderSide(color: tokens.border, width: 1),
          ),
        ),
        child: const SafeArea(
          top: false,
          child: Center(
            child: AdsBanner(tier: AdTrafficTier.tier1),
          ),
        ),
      );
    }

    return Container(
      key: const Key('callshield_ad_banner'),
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: tokens.surfaceElevated,
        border: Border(
          top: BorderSide(color: tokens.border, width: 1),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              border: Border.all(color: tokens.borderStrong),
            ),
            child: Text(
              'AD',
              style: theme.textTheme.labelSmall?.copyWith(
                fontSize: 9,
                fontWeight: FontWeight.w700,
                color: tokens.textMuted,
                letterSpacing: 0.6,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Ad-free & Cloud Sync with Pro',
              style: theme.textTheme.bodySmall?.copyWith(
                color: tokens.textSecondary,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(width: 6),
          TextButton(
            onPressed: onUpgradeTap,
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              foregroundColor: tokens.proGold,
            ),
            child: const Text(
              'Remove ads',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

/// High-conversion Monthly Pro card displayed in Settings (no lifetime buyout).
class ProSettingsCard extends StatelessWidget {
  final bool isSubscribed;
  final VoidCallback onActionTap;

  const ProSettingsCard({
    super.key,
    required this.isSubscribed,
    required this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF19222C), tokens.proGoldSurface]
              : [tokens.surface, tokens.proGoldSurface],
        ),
        border: Border.all(
          color: tokens.proGold.withValues(alpha: isSubscribed ? 0.6 : 0.4),
          width: 1,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: tokens.proGold.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isSubscribed
                        ? Icons.verified_rounded
                        : Icons.workspace_premium_rounded,
                    color: tokens.proGold,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isSubscribed
                            ? 'Pyro Call Shield Pro (Active)'
                            : 'Pyro Call Shield Pro',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: tokens.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isSubscribed
                            ? 'Monthly plan · Ad-free & Cloud Sync live'
                            : '\$3.99/month · Cancel anytime',
                        style: CallShieldColors.tabular(
                          theme.textTheme.bodySmall?.copyWith(
                            color: tokens.proGold,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSubscribed) const ProBadge(label: 'ACTIVE'),
              ],
            ),
            const SizedBox(height: 14),
            _BenefitLine(
              text: 'Ad-free experience across every screen',
              icon: Icons.block_rounded,
              color: tokens.accent,
            ),
            const SizedBox(height: 6),
            _BenefitLine(
              text: 'Encrypted Cloud Sync & Backup across devices',
              icon: Icons.cloud_done_outlined,
              color: tokens.accent,
            ),
            const SizedBox(height: 6),
            _BenefitLine(
              text: 'Priority spam signature updates',
              icon: Icons.bolt_rounded,
              color: tokens.accentSecondary,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: isSubscribed
                  ? OutlinedButton(
                      onPressed: onActionTap,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: tokens.textPrimary,
                        side: BorderSide(color: tokens.borderStrong),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Pro Active · Manage Plan'),
                    )
                  : FilledButton(
                      onPressed: onActionTap,
                      style: FilledButton.styleFrom(
                        backgroundColor: tokens.proGold,
                        foregroundColor: const Color(0xFF1A1405),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                      child: const Text(
                        'Start Monthly Pro',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BenefitLine extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;

  const _BenefitLine({
    required this.text,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    return Row(
      children: [
        Icon(icon, size: 15, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
          ),
        ),
      ],
    );
  }
}

/// Modal bottom sheet presenting the Monthly Pro subscription (no lifetime buyout).
Future<void> showProSubscriptionSheet(
  BuildContext context, {
  required bool isSubscribed,
  required VoidCallback onSubscribe,
  required VoidCallback onCancel,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) {
      final tokens = ctx.shieldColors;
      final theme = Theme.of(ctx);

      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: tokens.proGoldSurface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: tokens.proGold.withValues(alpha: 0.45),
                      ),
                    ),
                    child: Icon(
                      Icons.workspace_premium_rounded,
                      color: tokens.proGold,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Pyro Call Shield Pro',
                          style: theme.textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: tokens.textPrimary,
                          ),
                        ),
                        Text(
                          'Simple monthly plan · \$3.99/mo',
                          style: CallShieldColors.tabular(
                            theme.textTheme.bodySmall?.copyWith(
                              color: tokens.proGold,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: tokens.surfaceElevated,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: tokens.border),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Text(
                            'FEATURE',
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: tokens.textMuted,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.6,
                              fontSize: 10,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Free',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: tokens.textSecondary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: Text(
                            'Pro',
                            textAlign: TextAlign.end,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: tokens.proGold,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Divider(height: 16, color: tokens.borderStrong),
                    _ComparisonRow(
                      feature: 'Core local call screening',
                      freeValue: 'Included',
                      proValue: 'Included',
                      tokens: tokens,
                    ),
                    Divider(height: 18, color: tokens.border),
                    _ComparisonRow(
                      feature: 'Smart Presets & Quiet Hours',
                      freeValue: 'Included',
                      proValue: 'Included',
                      tokens: tokens,
                    ),
                    Divider(height: 18, color: tokens.border),
                    _ComparisonRow(
                      feature: 'Ads',
                      freeValue: 'Shown',
                      proValue: 'Ad-free',
                      highlightPro: true,
                      tokens: tokens,
                    ),
                    Divider(height: 18, color: tokens.border),
                    _ComparisonRow(
                      feature: 'Cloud Sync & Backup',
                      freeValue: 'Locked',
                      proValue: 'Included',
                      highlightPro: true,
                      tokens: tokens,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Monthly subscription only. Cancel anytime — all core call screening & local rules remain free.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              const SizedBox(height: 18),
              if (isSubscribed) ...[
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      onCancel();
                      Navigator.of(ctx).pop();
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: tokens.danger,
                      side: BorderSide(color: tokens.danger.withValues(alpha: 0.5)),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text('Pause Monthly Plan'),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    child: const Text('Done'),
                  ),
                ),
              ] else ...[
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    key: const Key('subscribe_monthly_button'),
                    onPressed: () {
                      onSubscribe();
                      Navigator.of(ctx).pop();
                    },
                    style: FilledButton.styleFrom(
                      backgroundColor: tokens.proGold,
                      foregroundColor: const Color(0xFF1A1405),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      'Subscribe Monthly',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: TextButton(
                    onPressed: () => Navigator.of(ctx).pop(),
                    style: TextButton.styleFrom(foregroundColor: tokens.textMuted),
                    child: const Text('Not now'),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    },
  );
}

class _ComparisonRow extends StatelessWidget {
  final String feature;
  final String freeValue;
  final String proValue;
  final bool highlightPro;
  final CallShieldColors tokens;

  const _ComparisonRow({
    required this.feature,
    required this.freeValue,
    required this.proValue,
    required this.tokens,
    this.highlightPro = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.bodySmall;
    return Row(
      children: [
        Expanded(
          flex: 5,
          child: Text(
            feature,
            style: style?.copyWith(
              color: tokens.textPrimary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            freeValue,
            textAlign: TextAlign.center,
            style: style?.copyWith(color: tokens.textMuted),
          ),
        ),
        Expanded(
          flex: 2,
          child: Text(
            proValue,
            textAlign: TextAlign.end,
            style: style?.copyWith(
              color: highlightPro ? tokens.accent : tokens.textPrimary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
