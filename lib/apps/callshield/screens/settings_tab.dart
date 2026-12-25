import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/pro_subscription_sheet.dart';

/// Tab 4: Monthly Pro subscription card, system preferences, theme switcher, and health checklist.
class SettingsTab extends StatelessWidget {
  final bool isMonthlySubscribed;
  final bool overlayEnabled;
  final ThemeMode themeMode;
  final String cloudStatusSubtitle;
  final VoidCallback onOpenSubscription;
  final ValueChanged<bool> onOverlayChanged;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const SettingsTab({
    super.key,
    required this.isMonthlySubscribed,
    required this.overlayEnabled,
    required this.themeMode,
    this.cloudStatusSubtitle = 'Shared database & backup active',
    required this.onOpenSubscription,
    required this.onOverlayChanged,
    required this.onThemeModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Text(
          'Settings',
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: tokens.textPrimary,
            letterSpacing: -0.4,
          ),
        ),
        const SizedBox(height: 12),

        // Monthly Pro Card (NO lifetime buyout)
        ProSettingsCard(
          isSubscribed: isMonthlySubscribed,
          onActionTap: onOpenSubscription,
        ),
        const SizedBox(height: 20),

        // System & Experience
        Text(
          'System & Experience',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: tokens.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Material(
          color: tokens.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(color: tokens.border),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              SwitchListTile(
                secondary: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: tokens.accentSecondary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.layers_outlined,
                    size: 18,
                    color: tokens.accentSecondary,
                  ),
                ),
                title: Text(
                  'Caller ID Overlay',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: tokens.textPrimary,
                  ),
                ),
                subtitle: Text(
                  'Show caller info during incoming calls',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                value: overlayEnabled,
                onChanged: onOverlayChanged,
              ),
              Divider(height: 1, color: tokens.border),
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: (isMonthlySubscribed
                            ? tokens.accent
                            : tokens.proGold)
                        .withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    isMonthlySubscribed
                        ? Icons.cloud_sync_outlined
                        : Icons.lock_outline_rounded,
                    size: 18,
                    color: isMonthlySubscribed ? tokens.accent : tokens.proGold,
                  ),
                ),
                title: Text(
                  'Cloud Sync & Backup',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: tokens.textPrimary,
                  ),
                ),
                subtitle: Text(
                  isMonthlySubscribed
                      ? cloudStatusSubtitle
                      : 'Monthly subscription required',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: isMonthlySubscribed
                        ? tokens.accent
                        : tokens.textSecondary,
                  ),
                ),
                trailing: isMonthlySubscribed
                    ? Icon(Icons.chevron_right_rounded, color: tokens.textMuted)
                    : TextButton(
                        onPressed: onOpenSubscription,
                        style: TextButton.styleFrom(
                          foregroundColor: tokens.proGold,
                        ),
                        child: const Text(
                          'Unlock',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                onTap: onOpenSubscription,
              ),
              Divider(height: 1, color: tokens.border),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.contrast_rounded,
                          size: 18,
                          color: tokens.textSecondary,
                        ),
                        const SizedBox(width: 10),
                        Text(
                          'Appearance',
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: tokens.textPrimary,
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
                        children: [
                          _ThemeOption(
                            label: 'System',
                            selected: themeMode == ThemeMode.system,
                            onTap: () => onThemeModeChanged(ThemeMode.system),
                          ),
                          _ThemeOption(
                            label: 'Light',
                            selected: themeMode == ThemeMode.light,
                            onTap: () => onThemeModeChanged(ThemeMode.light),
                          ),
                          _ThemeOption(
                            label: 'Dark',
                            selected: themeMode == ThemeMode.dark,
                            onTap: () => onThemeModeChanged(ThemeMode.dark),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Protection Health Checklist
        Text(
          'Protection Health',
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: tokens.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(
            color: tokens.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: tokens.border),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Column(
            children: const [
              _HealthRow(label: 'Call Screening Role', status: 'Ready'),
              Divider(height: 1),
              _HealthRow(label: 'Notification Access', status: 'Ready'),
              Divider(height: 1),
              _HealthRow(label: 'Local Rule Engine', status: 'Active'),
              Divider(height: 1),
              _HealthRow(label: 'Background Keep-Alive', status: 'Optimal'),
            ],
          ),
        ),
      ],
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(999),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: selected ? tokens.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            border: selected
                ? Border.all(color: tokens.accent.withValues(alpha: 0.45))
                : null,
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
              color: selected ? tokens.textPrimary : tokens.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _HealthRow extends StatelessWidget {
  final String label;
  final String status;

  const _HealthRow({required this.label, required this.status});

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Row(
        children: [
          Icon(
            Icons.check_circle_rounded,
            size: 16,
            color: tokens.safe,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: tokens.textPrimary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            status,
            style: theme.textTheme.labelSmall?.copyWith(
              color: tokens.safe,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
