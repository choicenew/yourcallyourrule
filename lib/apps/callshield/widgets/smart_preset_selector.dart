import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/models/callshield_models.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// One-tap Smart Preset selector (Balanced / Strict / Quiet Focus / Custom Pro).
class SmartPresetSelector extends StatelessWidget {
  final SmartPreset selected;
  final bool enabled;
  final bool isPro;
  final ValueChanged<SmartPreset> onChanged;

  const SmartPresetSelector({
    super.key,
    required this.selected,
    required this.enabled,
    this.isPro = false,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Smart Presets',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: tokens.textPrimary,
                letterSpacing: 0.1,
              ),
            ),
            const Spacer(),
            Text(
              'One-tap',
              style: theme.textTheme.labelSmall?.copyWith(
                color: tokens.textMuted,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: tokens.surfaceElevated,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: tokens.border),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: SmartPreset.values.map((preset) {
                final isSelected = preset == selected;
                final isLocked = preset == SmartPreset.custom && !isPro;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (enabled
                            ? tokens.surface
                            : tokens.surface.withValues(alpha: 0.7))
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                    border: isSelected
                        ? Border.all(
                            color: preset == SmartPreset.custom
                                ? tokens.proGold.withValues(alpha: 0.55)
                                : (enabled
                                    ? tokens.accent.withValues(alpha: 0.45)
                                    : tokens.borderStrong),
                          )
                        : null,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      key: Key('preset_${preset.name}'),
                      borderRadius: BorderRadius.circular(999),
                      onTap: () => onChanged(preset),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 9,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              preset.icon,
                              size: 14,
                              color: isLocked
                                  ? tokens.proGold
                                  : (isSelected && enabled
                                      ? (preset == SmartPreset.custom
                                          ? tokens.proGold
                                          : tokens.accent)
                                      : tokens.textSecondary),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              preset.label,
                              maxLines: 1,
                              style: theme.textTheme.labelMedium?.copyWith(
                                fontWeight: isSelected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: isLocked
                                    ? tokens.proGold
                                    : (isSelected
                                        ? tokens.textPrimary
                                        : tokens.textSecondary),
                              ),
                            ),
                            if (isLocked) ...[
                              const SizedBox(width: 4),
                              Icon(
                                Icons.lock_rounded,
                                size: 11,
                                color: tokens.proGold,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 8),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: Row(
            key: ValueKey('${selected.name}-$enabled'),
            children: [
              Icon(
                enabled ? Icons.auto_awesome : Icons.info_outline,
                size: 13,
                color: enabled ? tokens.accent : tokens.textMuted,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  enabled
                      ? selected.summary
                      : 'Paused · Tap the shield or switch to resume ${selected.label} protection.',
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
}
