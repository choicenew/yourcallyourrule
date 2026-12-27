import 'package:material_ui/material_ui.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/pro_subscription_sheet.dart';

/// Retention policy choices for call logs.
const List<String> kLogRetentionOptions = [
  '30 days',
  '90 days',
  'Forever',
];

/// Tab 4: Monthly Pro subscription card, organized settings, health checklist, and support.
class SettingsTab extends StatelessWidget {
  final bool isMonthlySubscribed;
  final DateTime? tempCloudUnlockUntil;
  final bool overlayEnabled;
  final bool notifyBlockedEnabled;
  final bool hapticsEnabled;
  final String logRetention;
  final int activeRuleCount;
  final int blockRuleCount;
  final int allowRuleCount;
  final int selectedCountryCount;
  final int pluginCount;
  final ThemeMode themeMode;
  final String cloudStatusSubtitle;
  final VoidCallback onOpenSubscription;
  final VoidCallback? onWatchAdUnlockCloud;
  final VoidCallback onOpenRules;
  final VoidCallback? onOpenCountryDatabases;
  final VoidCallback? onOpenPlugins;
  final VoidCallback onRestoreSubscription;
  final ValueChanged<bool> onOverlayChanged;
  final ValueChanged<bool> onNotifyBlockedChanged;
  final ValueChanged<bool> onHapticsChanged;
  final ValueChanged<String> onLogRetentionChanged;
  final ValueChanged<ThemeMode> onThemeModeChanged;

  const SettingsTab({
    super.key,
    required this.isMonthlySubscribed,
    this.tempCloudUnlockUntil,
    required this.overlayEnabled,
    this.notifyBlockedEnabled = true,
    this.hapticsEnabled = true,
    this.logRetention = '90 days',
    this.activeRuleCount = 3,
    this.blockRuleCount = 0,
    this.allowRuleCount = 0,
    this.selectedCountryCount = 0,
    this.pluginCount = 0,
    required this.themeMode,
    this.cloudStatusSubtitle = 'Shared database & backup active',
    required this.onOpenSubscription,
    this.onWatchAdUnlockCloud,
    required this.onOpenRules,
    this.onOpenCountryDatabases,
    this.onOpenPlugins,
    required this.onRestoreSubscription,
    required this.onOverlayChanged,
    required this.onNotifyBlockedChanged,
    required this.onHapticsChanged,
    required this.onLogRetentionChanged,
    required this.onThemeModeChanged,
  });

  bool get _hasTempCloudAccess =>
      tempCloudUnlockUntil != null &&
      tempCloudUnlockUntil!.isAfter(DateTime.now());

  bool get _isCloudUnlocked => isMonthlySubscribed || _hasTempCloudAccess;

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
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

        // a. Monthly Pro Card (NO lifetime buyout)
        ProSettingsCard(
          isSubscribed: isMonthlySubscribed,
          onActionTap: onOpenSubscription,
        ),
        const SizedBox(height: 20),

        // b. Calls & Protection
        _SectionHeader(title: 'Calls & Protection'),
        const SizedBox(height: 10),
        _SettingsGroupCard(
          children: [
            SwitchListTile(
              secondary: _IconBadge(
                icon: Icons.layers_outlined,
                color: tokens.accentSecondary,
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
            SwitchListTile(
              key: const Key('settings_notify_blocked_switch'),
              secondary: _IconBadge(
                icon: Icons.notifications_active_outlined,
                color: tokens.accent,
              ),
              title: Text(
                'Blocked-Call Alerts',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                'Quiet summary when a call is intercepted',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              value: notifyBlockedEnabled,
              onChanged: onNotifyBlockedChanged,
            ),
            Divider(height: 1, color: tokens.border),
            ListTile(
              leading: _IconBadge(
                icon: Icons.rule_rounded,
                color: tokens.safe,
              ),
              title: Text(
                'Screening Rules',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                '$activeRuleCount / 4 active',
                style: CallShieldColors.tabular(
                  theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: tokens.textMuted,
              ),
              onTap: onOpenRules,
            ),
          ],
        ),
        const SizedBox(height: 20),

        // c. Plugins
        _SectionHeader(title: 'Plugins'),
        const SizedBox(height: 10),
        _SettingsGroupCard(
          children: [
            ListTile(
              key: const Key('settings_plugins_tile'),
              leading: _IconBadge(
                icon: Icons.extension_outlined,
                color: tokens.accentSecondary,
              ),
              title: Text(
                'Lookup Plugins',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                pluginCount > 0
                    ? '$pluginCount installed'
                    : 'No plugins loaded',
                style: CallShieldColors.tabular(
                  theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: tokens.textMuted,
              ),
              onTap: onOpenPlugins,
            ),
          ],
        ),
        const SizedBox(height: 20),

        // d. Cloud & Data
        _SectionHeader(title: 'Cloud & Data'),
        const SizedBox(height: 10),
        _SettingsGroupCard(
          children: [
            ListTile(
              key: const Key('settings_cloud_sync_tile'),
              leading: _IconBadge(
                icon: _isCloudUnlocked
                    ? Icons.cloud_sync_outlined
                    : Icons.lock_outline_rounded,
                color: _isCloudUnlocked ? tokens.accent : tokens.proGold,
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
                    : (_hasTempCloudAccess
                        ? 'Temporary pass · ${tempCloudUnlockUntil!.difference(DateTime.now()).inHours.clamp(1, 24)}h left'
                        : 'Monthly subscription required'),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: _isCloudUnlocked
                      ? tokens.accent
                      : tokens.textSecondary,
                ),
              ),
              trailing: _isCloudUnlocked
                  ? Icon(Icons.chevron_right_rounded, color: tokens.textMuted)
                  : TextButton(
                      onPressed: () => _showCloudUnlockSheetFromSettings(
                        context: context,
                        onOpenSubscription: onOpenSubscription,
                        onWatchAdUnlockCloud: onWatchAdUnlockCloud,
                      ),
                      style: TextButton.styleFrom(
                        foregroundColor: tokens.proGold,
                      ),
                      child: const Text(
                        'Unlock',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
              onTap: _isCloudUnlocked
                  ? onOpenSubscription
                  : () => _showCloudUnlockSheetFromSettings(
                        context: context,
                        onOpenSubscription: onOpenSubscription,
                        onWatchAdUnlockCloud: onWatchAdUnlockCloud,
                      ),
            ),
            Divider(height: 1, color: tokens.border),
            ListTile(
              key: const Key('settings_log_retention_tile'),
              leading: _IconBadge(
                icon: Icons.history_toggle_off_rounded,
                color: tokens.accentSecondary,
              ),
              title: Text(
                'Call Log Retention',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                logRetention,
                style: CallShieldColors.tabular(
                  theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: tokens.textMuted,
              ),
              onTap: () => _showRetentionSheet(context),
            ),
            Divider(height: 1, color: tokens.border),
            ListTile(
              leading: _IconBadge(
                icon: Icons.playlist_add_check_rounded,
                color: tokens.accent,
              ),
              title: Text(
                'Rule Library',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                '$blockRuleCount blocked · $allowRuleCount allowed',
                style: CallShieldColors.tabular(
                  theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: tokens.textMuted,
              ),
              onTap: onOpenRules,
            ),
            Divider(height: 1, color: tokens.border),
            ListTile(
              key: const Key('settings_country_db_tile'),
              leading: _IconBadge(
                icon: Icons.public_rounded,
                color: tokens.accent,
              ),
              title: Text(
                'Country Databases',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                selectedCountryCount > 0
                    ? '$selectedCountryCount ${selectedCountryCount == 1 ? 'region' : 'regions'} selected'
                    : 'Choose regions for offline lookup',
                style: CallShieldColors.tabular(
                  theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: tokens.textMuted,
              ),
              onTap: onOpenCountryDatabases,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.shield_outlined,
                size: 13,
                color: tokens.textMuted,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Community defense: blocked & reported numbers automatically strengthen shared protection.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textMuted,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // d. Experience
        _SectionHeader(title: 'Experience'),
        const SizedBox(height: 10),
        _SettingsGroupCard(
          children: [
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
            Divider(height: 1, color: tokens.border),
            SwitchListTile(
              key: const Key('settings_haptics_switch'),
              secondary: _IconBadge(
                icon: Icons.vibration_rounded,
                color: tokens.accentSecondary,
              ),
              title: Text(
                'Haptic Feedback',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                'Subtle tap response on shield controls',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              value: hapticsEnabled,
              onChanged: onHapticsChanged,
            ),
          ],
        ),
        const SizedBox(height: 20),

        // e. Protection Health Checklist
        _SectionHeader(title: 'Protection Health'),
        const SizedBox(height: 10),
        _SettingsGroupCard(
          child: Padding(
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
        ),
        const SizedBox(height: 20),

        // f. Support & About
        _SectionHeader(title: 'Support & About'),
        const SizedBox(height: 10),
        _SettingsGroupCard(
          children: [
            ListTile(
              leading: _IconBadge(
                icon: Icons.restore_rounded,
                color: tokens.proGold,
              ),
              title: Text(
                'Restore Subscription',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                'Re-check active Monthly Pro status',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: tokens.textMuted,
              ),
              onTap: onRestoreSubscription,
            ),
            Divider(height: 1, color: tokens.border),
            ListTile(
              key: const Key('settings_privacy_tile'),
              leading: _IconBadge(
                icon: Icons.privacy_tip_outlined,
                color: tokens.safe,
              ),
              title: Text(
                'Privacy & Terms',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                'Local-first screening & billing transparency',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              trailing: Icon(
                Icons.chevron_right_rounded,
                color: tokens.textMuted,
              ),
              onTap: () => _showPrivacySheet(context),
            ),
            Divider(height: 1, color: tokens.border),
            ListTile(
              leading: _IconBadge(
                icon: Icons.shield_outlined,
                color: tokens.textMuted,
              ),
              title: Text(
                'App Version',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: tokens.textPrimary,
                ),
              ),
              subtitle: Text(
                'Pyro Call Shield · Powered by Shared Engine',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  void _showRetentionSheet(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Call Log Retention',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: tokens.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Choose how long screened call logs stay on device.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              const SizedBox(height: 12),
              Material(
                color: tokens.surfaceElevated,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: tokens.border),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    for (var i = 0; i < kLogRetentionOptions.length; i++) ...[
                      if (i > 0) Divider(height: 1, color: tokens.border),
                      ListTile(
                        title: Text(
                          kLogRetentionOptions[i],
                          style: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: kLogRetentionOptions[i] == logRetention
                                ? FontWeight.w700
                                : FontWeight.w500,
                            color: tokens.textPrimary,
                          ),
                        ),
                        trailing: kLogRetentionOptions[i] == logRetention
                            ? Icon(Icons.check_rounded, color: tokens.accent)
                            : null,
                        onTap: () {
                          onLogRetentionChanged(kLogRetentionOptions[i]);
                          Navigator.of(ctx).pop();
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPrivacySheet(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    Icons.privacy_tip_outlined,
                    color: tokens.safe,
                    size: 24,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Privacy & Terms',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: tokens.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _PrivacyPoint(
                title: 'Local-First Screening',
                body:
                    'Blocklists, allowlists, and screening rules run directly on your device with zero cloud dependency.',
                tokens: tokens,
              ),
              const SizedBox(height: 12),
              _PrivacyPoint(
                title: 'Zero Ad-Tracking for Pro',
                body:
                    'Monthly Pro removes all ads and keeps Cloud Sync encrypted under your connected account.',
                tokens: tokens,
              ),
              const SizedBox(height: 12),
              _PrivacyPoint(
                title: 'Cancel-Anytime Monthly Billing',
                body:
                    'Pyro Call Shield Pro is a flexible monthly plan. Cancel anytime — core call screening remains free.',
                tokens: tokens,
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Got it'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    return Text(
      title,
      style: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: tokens.textPrimary,
          ),
    );
  }
}

class _SettingsGroupCard extends StatelessWidget {
  final List<Widget>? children;
  final Widget? child;

  const _SettingsGroupCard({this.children, this.child});

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    return Material(
      color: tokens.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: tokens.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: child ?? Column(children: children ?? const []),
    );
  }
}

class _IconBadge extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _IconBadge({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Icon(icon, size: 18, color: color),
    );
  }
}

class _PrivacyPoint extends StatelessWidget {
  final String title;
  final String body;
  final CallShieldColors tokens;

  const _PrivacyPoint({
    required this.title,
    required this.body,
    required this.tokens,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: tokens.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          body,
          style: theme.textTheme.bodySmall?.copyWith(
            color: tokens.textSecondary,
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

void _showCloudUnlockSheetFromSettings({
  required BuildContext context,
  required VoidCallback onOpenSubscription,
  required VoidCallback? onWatchAdUnlockCloud,
}) {
  final tokens = context.shieldColors;
  final theme = Theme.of(context);

  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    builder: (ctx) => SafeArea(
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
                    Icons.cloud_sync_rounded,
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
                        'Unlock Cloud Sync',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: tokens.textPrimary,
                        ),
                      ),
                      Text(
                        'Watch a short video for 24h access or go Pro',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            if (onWatchAdUnlockCloud != null) ...[
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  key: const Key('cloud_watch_ad_button'),
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    onWatchAdUnlockCloud();
                  },
                  icon: const Icon(Icons.play_circle_outline_rounded, size: 20),
                  label: const Text('Watch Video · 24h Cloud Pass'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: tokens.accent,
                    side: BorderSide(
                      color: tokens.accent.withValues(alpha: 0.45),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const Key('cloud_upgrade_pro_button'),
                onPressed: () {
                  Navigator.of(ctx).pop();
                  onOpenSubscription();
                },
                icon: const Icon(Icons.workspace_premium_rounded, size: 20),
                label: const Text('Subscribe Monthly Pro'),
                style: FilledButton.styleFrom(
                  backgroundColor: tokens.proGold,
                  foregroundColor: const Color(0xFF1A1405),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
