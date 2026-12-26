import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// Compact KPI tile with tabular numerals, subtle rolling number transition, and hairline border.
class ShieldStatTile extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color? valueColor;
  final Color? iconColor;
  final VoidCallback? onTap;

  const ShieldStatTile({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    this.valueColor,
    this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final effectiveIconColor = iconColor ?? tokens.accent;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    final valueStyle = CallShieldColors.tabular(
      theme.textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: valueColor ?? tokens.textPrimary,
        letterSpacing: -0.4,
      ),
    );

    final valueText = Text(
      value,
      key: ValueKey(value),
      style: valueStyle,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );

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
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: effectiveIconColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 16, color: effectiveIconColor),
              ),
              const SizedBox(height: 10),
              if (reduceMotion)
                valueText
              else
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 260),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  transitionBuilder: (child, animation) {
                    final offset = Tween<Offset>(
                      begin: const Offset(0, 0.35),
                      end: Offset.zero,
                    ).animate(animation);
                    return FadeTransition(
                      opacity: animation,
                      child: SlideTransition(
                        position: offset,
                        child: child,
                      ),
                    );
                  },
                  child: valueText,
                ),
              const SizedBox(height: 2),
              Text(
                label,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
