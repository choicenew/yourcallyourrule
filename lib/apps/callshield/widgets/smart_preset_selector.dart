import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/models/callshield_models.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// One-tap 3-segment Smart Preset selector (Balanced / Strict / Quiet Focus).
class SmartPresetSelector extends StatelessWidget {
  final SmartPreset selected;
  final bool enabled;
  final ValueChanged<SmartPreset> onChanged;

  const SmartPresetSelector({
    super.key,
    required this.selected,
    required this.enabled,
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
          child: Row(
            children: SmartPreset.values.map((preset) {
              final isSelected = preset == selected;
              return Expanded(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? (enabled
                            ? tokens.surface
                            : tokens.surface.withValues(alpha: 0.7))
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                    border: isSelected
                        ? Border.all(
                            color: enabled
                                ? tokens.accent.withValues(alpha: 0.45)
                                : tokens.borderStrong,
                          )
                        : null,
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(999),
                      onTap: () => onChanged(preset),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 10,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              preset.icon,
                              size: 14,
                              color: isSelected && enabled
                                  ? tokens.accent
                                  : tokens.textSecondary,
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                preset.label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  fontWeight: isSelected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: isSelected
                                      ? tokens.textPrimary
                                      : tokens.textSecondary,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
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
