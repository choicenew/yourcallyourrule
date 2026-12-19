import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yourcallyourrule/core/coordinator/app_hub_exchange_connector.dart';
import 'package:yourcallyourrule/features/phone_coordinator/services/call_coordinator_service.dart';
import 'package:yourcallyourrule/features/phone_history/provider/call_event_listener_provider.dart';
import 'package:yourcallyourrule/theme/app_theme.dart';
import 'package:yourcallyourrule/theme/theme_provider.dart';

class CallShieldApp extends ConsumerWidget {
  const CallShieldApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Wire shared core connectors, call coordinator, and call event listener
    ref.watch(appHubExchangeConnectorProvider);
    ref.watch(callCoordinatorServiceProvider);
    ref.watch(callEventListenerProvider);

    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Pyro Call Shield',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const CallShieldHomePage(),
    );
  }
}

class CallShieldHomePage extends ConsumerStatefulWidget {
  const CallShieldHomePage({super.key});

  @override
  ConsumerState<CallShieldHomePage> createState() => _CallShieldHomePageState();
}

class _CallShieldHomePageState extends ConsumerState<CallShieldHomePage> {
  int _currentIndex = 0;
  bool _shieldEnabled = true;
  bool _overlayEnabled = true;
  bool _isMonthlySubscribed = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pyro Call Shield'),
        centerTitle: false,
        actions: [
          if (!_isMonthlySubscribed)
            TextButton.icon(
              onPressed: _showMonthlySubscriptionDialog,
              icon: const Icon(Icons.workspace_premium_outlined),
              label: const Text('Subscribe'),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                _buildShieldTab(theme, colorScheme),
                _buildHistoryTab(theme),
                _buildSettingsTab(theme, colorScheme),
              ],
            ),
          ),
          if (!_isMonthlySubscribed) _buildAdBanner(theme, colorScheme),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.shield_outlined),
            selectedIcon: Icon(Icons.shield),
            label: 'Shield',
          ),
          NavigationDestination(
            icon: Icon(Icons.history_outlined),
            selectedIcon: Icon(Icons.history),
            label: 'History',
          ),
          NavigationDestination(
            icon: Icon(Icons.tune_outlined),
            selectedIcon: Icon(Icons.tune),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget _buildAdBanner(ThemeData theme, ColorScheme colorScheme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: colorScheme.surfaceContainerHighest,
      child: Row(
        children: [
          Icon(Icons.ads_click, size: 18, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Ad · Subscribe monthly to remove ads & unlock Cloud Sync',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          TextButton(
            onPressed: _showMonthlySubscriptionDialog,
            child: const Text('Upgrade'),
          ),
        ],
      ),
    );
  }

  void _showMonthlySubscriptionDialog() {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Pyro Call Shield Pro'),
        content: const Text(
          'Monthly subscription unlocks Cloud Sync and removes all ads. '
          'Core call protection remains free.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Not now'),
          ),
          FilledButton(
            onPressed: () {
              setState(() => _isMonthlySubscribed = true);
              Navigator.of(ctx).pop();
            },
            child: const Text('Subscribe Monthly'),
          ),
        ],
      ),
    );
  }

  Widget _buildShieldTab(ThemeData theme, ColorScheme colorScheme) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          elevation: 0,
          color: _shieldEnabled
              ? colorScheme.primaryContainer
              : colorScheme.surfaceContainerHighest,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      _shieldEnabled ? Icons.verified_user : Icons.gpp_maybe,
                      size: 36,
                      color: _shieldEnabled
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _shieldEnabled ? 'Protection Active' : 'Protection Paused',
                            style: theme.textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _shieldEnabled
                                ? 'Spam & unknown calls are filtered automatically.'
                                : 'Tap the switch to resume call protection.',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _shieldEnabled,
                      onChanged: (v) => setState(() => _shieldEnabled = v),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Card(
          child: Column(
            children: [
              ListTile(
                leading: Icon(Icons.block),
                title: Text('Block List'),
                subtitle: Text('Manage blocked numbers & patterns'),
                trailing: Icon(Icons.chevron_right),
              ),
              Divider(height: 1),
              ListTile(
                leading: Icon(Icons.check_circle_outline),
                title: Text('Allow List'),
                subtitle: Text('Contacts & trusted numbers'),
                trailing: Icon(Icons.chevron_right),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHistoryTab(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.call_received, size: 48, color: theme.colorScheme.outline),
          const SizedBox(height: 12),
          Text('No recent blocked calls', style: theme.textTheme.titleMedium),
          const SizedBox(height: 4),
          Text(
            'Incoming call activity will appear here.',
            style: theme.textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTab(ThemeData theme, ColorScheme colorScheme) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: Column(
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.layers_outlined),
                title: const Text('Caller ID Overlay'),
                subtitle: const Text('Show caller info during incoming calls'),
                value: _overlayEnabled,
                onChanged: (v) => setState(() => _overlayEnabled = v),
              ),
              const Divider(height: 1),
              ListTile(
                leading: Icon(
                  _isMonthlySubscribed ? Icons.cloud_sync_outlined : Icons.lock_outline,
                  color: _isMonthlySubscribed ? null : colorScheme.outline,
                ),
                title: const Text('Cloud Sync'),
                subtitle: Text(
                  _isMonthlySubscribed
                      ? 'Shared database & backup active'
                      : 'Monthly subscription required',
                ),
                trailing: _isMonthlySubscribed
                    ? const Icon(Icons.chevron_right)
                    : TextButton(
                        onPressed: _showMonthlySubscriptionDialog,
                        child: const Text('Subscribe'),
                      ),
                onTap: _isMonthlySubscribed ? () {} : _showMonthlySubscriptionDialog,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
