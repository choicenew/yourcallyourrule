import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pyro_ads_hub/pyro_ads_hub.dart';
import 'package:pyro_ads_protocol/pyro_ads_protocol.dart';
import 'package:pyro_phone_call_history_protocol/pyro_phone_call_history_protocol.dart';
import 'package:pyro_phone_rules_protocol/pyro_phone_rules_protocol.dart';
import 'package:pyro_purchase_core/pyro_purchase_core.dart';
import 'package:yourcallyourrule/apps/callshield/models/callshield_models.dart';
import 'package:yourcallyourrule/apps/callshield/screens/activity_tab.dart';
import 'package:yourcallyourrule/apps/callshield/screens/rules_tab.dart';
import 'package:yourcallyourrule/apps/callshield/screens/settings_tab.dart';
import 'package:yourcallyourrule/apps/callshield/screens/shield_tab.dart';
import 'package:yourcallyourrule/apps/callshield/services/shield_quotes_service.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/country_databases_sheet.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/number_lookup_sheet.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/plugins_sheet.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/pro_subscription_sheet.dart';
import 'package:yourcallyourrule/apps/callshield/widgets/shield_receipt_sheet.dart';
import 'package:yourcallyourrule/core/coordinator/app_coordinator.dart';
import 'package:yourcallyourrule/core/coordinator/app_hub_exchange_connector.dart';
import 'package:yourcallyourrule/features/cloud_drive/providers/cloud_sync_provider.dart';
import 'package:yourcallyourrule/features/commercial/services/commercial_service.dart';
import 'package:yourcallyourrule/features/config/data/repositories/config_repository.dart';
import 'package:yourcallyourrule/features/country_database/provider/country_selection_provider.dart';
import 'package:yourcallyourrule/features/home/di/home_stats_provider.dart';
import 'package:yourcallyourrule/features/local_filter/config/local_count_filter_config.dart';
import 'package:yourcallyourrule/features/local_filter/services/local_count_filter_service.dart';
import 'package:yourcallyourrule/features/phone_coordinator/services/call_coordinator_service.dart';
import 'package:yourcallyourrule/features/phone_evaluators/evaluators/call_protection_service.dart';
import 'package:yourcallyourrule/features/phone_filter/providers/sim_slot_config_provider.dart';
import 'package:yourcallyourrule/features/phone_history/provider/call_event_listener_provider.dart';
import 'package:yourcallyourrule/features/phone_history/providers/call_logs_provider.dart';
import 'package:yourcallyourrule/features/phone_plugin/providers/plugins_provider.dart';
import 'package:yourcallyourrule/features/phone_rules/providers/rules_provider.dart';
import 'package:yourcallyourrule/features/phone_time_interception/service/time_interceptor_service.dart';
import 'package:yourcallyourrule/features/phone_time_interception/time_interceptor_config.dart';
import 'package:yourcallyourrule/features/remote_filter/config/remote_number_filter_config.dart';
import 'package:yourcallyourrule/features/remote_filter/services/remote_number_service.dart';
import 'package:yourcallyourrule/theme/theme_provider.dart';

class CallShieldApp extends ConsumerWidget {
  const CallShieldApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(appHubExchangeConnectorProvider);
    ref.watch(callCoordinatorServiceProvider);
    ref.watch(callEventListenerProvider);

    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Pyro Call Shield',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: CallShieldTheme.light,
      darkTheme: CallShieldTheme.dark,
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
  static const String _overlayPrefKey = 'config_callshield_overlay_enabled';
  static const String _notifyBlockedPrefKey = 'config_callshield_notify_blocked';
  static const String _logRetentionPrefKey = 'config_callshield_log_retention';
  static const String _hapticsPrefKey = 'config_callshield_haptics_enabled';
  static const String _tempCloudUnlockPrefKey =
      'config_callshield_temp_cloud_unlock_until';

  int _currentIndex = 0;
  bool? _manualShieldOverride;
  SmartPreset _selectedPreset = SmartPreset.balanced;
  bool _overlayEnabled = true;
  bool _notifyBlockedEnabled = true;
  bool _hapticsEnabled = true;
  String _logRetention = '90 days';
  DateTime? _tempCloudUnlockUntil;
  int? _expectedCallMinutes;
  Timer? _expectedCallTimer;
  CallActivityFilter _activityFilter = CallActivityFilter.all;

  @override
  void initState() {
    super.initState();
    _loadLocalPreferences();
  }

  @override
  void dispose() {
    _expectedCallTimer?.cancel();
    super.dispose();
  }

  void _setExpectedCallMinutes(int? minutes) {
    if (_hapticsEnabled) {
      HapticFeedback.selectionClick();
    }
    _expectedCallTimer?.cancel();
    _expectedCallTimer = null;
    setState(() {
      _expectedCallMinutes = minutes;
      if (minutes != null) {
        _manualShieldOverride = true;
      }
    });
    if (minutes != null) {
      debugPrint('CallShield Expecting-a-Call exemption enabled for ${minutes}m');
      _expectedCallTimer = Timer(Duration(minutes: minutes), () {
        if (!mounted) return;
        setState(() => _expectedCallMinutes = null);
      });
    } else {
      debugPrint('CallShield Expecting-a-Call exemption turned off');
    }
  }

  Future<void> _loadLocalPreferences() async {
    try {
      final repo = ref.read(configRepositoryProvider);
      await ShieldQuotesService.instance.loadCachedQuotes(repo);
      final overlayMap = await repo.getConfig(_overlayPrefKey);
      final notifyMap = await repo.getConfig(_notifyBlockedPrefKey);
      final retentionMap = await repo.getConfig(_logRetentionPrefKey);
      final hapticsMap = await repo.getConfig(_hapticsPrefKey);
      final tempCloudMap = await repo.getConfig(_tempCloudUnlockPrefKey);
      if (!mounted) return;
      setState(() {
        if (overlayMap?['enabled'] is bool) {
          _overlayEnabled = overlayMap!['enabled'] as bool;
        }
        if (notifyMap?['enabled'] is bool) {
          _notifyBlockedEnabled = notifyMap!['enabled'] as bool;
        }
        if (retentionMap?['value'] is String) {
          _logRetention = retentionMap!['value'] as String;
        }
        if (hapticsMap?['enabled'] is bool) {
          _hapticsEnabled = hapticsMap!['enabled'] as bool;
        }
        if (tempCloudMap?['iso'] is String) {
          final parsed = DateTime.tryParse(tempCloudMap!['iso'] as String);
          if (parsed != null && parsed.isAfter(DateTime.now())) {
            _tempCloudUnlockUntil = parsed;
          }
        }
      });
    } catch (e) {
      debugPrint('CallShield local preferences read skipped: $e');
    }
  }

  Future<void> _setOverlayPreference(bool value) async {
    setState(() => _overlayEnabled = value);
    try {
      await ref
          .read(configRepositoryProvider)
          .saveConfig(_overlayPrefKey, {'enabled': value});
    } catch (e) {
      debugPrint('CallShield overlay preference save skipped: $e');
    }
  }

  Future<void> _setNotifyBlockedPreference(bool value) async {
    setState(() => _notifyBlockedEnabled = value);
    try {
      await ref
          .read(configRepositoryProvider)
          .saveConfig(_notifyBlockedPrefKey, {'enabled': value});
    } catch (e) {
      debugPrint('CallShield notify-blocked preference save skipped: $e');
    }
  }

  Future<void> _setHapticsPreference(bool value) async {
    setState(() => _hapticsEnabled = value);
    try {
      await ref
          .read(configRepositoryProvider)
          .saveConfig(_hapticsPrefKey, {'enabled': value});
    } catch (e) {
      debugPrint('CallShield haptics preference save skipped: $e');
    }
  }

  Future<void> _setLogRetentionPreference(String value) async {
    setState(() => _logRetention = value);
    try {
      await ref
          .read(configRepositoryProvider)
          .saveConfig(_logRetentionPrefKey, {'value': value});
    } catch (e) {
      debugPrint('CallShield log-retention preference save skipped: $e');
    }
  }

  Future<void> _restoreSubscription() async {
    ref.invalidate(commercialProvider);
    final isPro = ref.read(isVipUserProvider);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          isPro
              ? 'Monthly Pro subscription is active.'
              : 'No active Monthly Pro subscription found.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  SimPolicy _deriveSimPolicy(bool sim1Enabled, bool sim2Enabled) {
    if (sim1Enabled && !sim2Enabled) return SimPolicy.sim1;
    if (!sim1Enabled && sim2Enabled) return SimPolicy.sim2;
    return SimPolicy.both;
  }

  Future<void> _applyPreset(SmartPreset preset) async {
    if (_hapticsEnabled) {
      HapticFeedback.selectionClick();
    }
    debugPrint('CallShield preset switched to: ${preset.name}');
    setState(() {
      _selectedPreset = preset;
      _manualShieldOverride = true;
    });

    final remoteConfig =
        ref.read(remoteNumberFilterConfigProvider).value ??
            const RemoteNumberFilterConfig();
    final countConfig =
        ref.read(localCountFilterConfigProvider).value ??
            const LocalCountFilterConfig();

    switch (preset) {
      case SmartPreset.balanced:
        await ref.read(remoteNumberFilterConfigProvider.notifier).updateConfig(
              remoteConfig.copyWith(enableRemoteNumberFilter: true),
            );
        await ref
            .read(timeInterceptorConfigProvider.notifier)
            .updateShouldIntercept(true);
        await ref
            .read(timeInterceptorConfigProvider.notifier)
            .updateDuration(30);
        await ref.read(localCountFilterConfigProvider.notifier).updateConfig(
              countConfig.copyWith(enableLocalCountFilter: false),
            );
        await ref.read(simSlotConfigProvider.notifier).enableSimSlotFilter(0);
        await ref.read(simSlotConfigProvider.notifier).enableSimSlotFilter(1);
      case SmartPreset.strict:
        await ref.read(remoteNumberFilterConfigProvider.notifier).updateConfig(
              remoteConfig.copyWith(enableRemoteNumberFilter: true),
            );
        await ref
            .read(timeInterceptorConfigProvider.notifier)
            .updateShouldIntercept(true);
        await ref
            .read(timeInterceptorConfigProvider.notifier)
            .updateDuration(60);
        await ref.read(localCountFilterConfigProvider.notifier).updateConfig(
              countConfig.copyWith(
                enableLocalCountFilter: true,
                countThreshold: 2,
              ),
            );
        await ref.read(simSlotConfigProvider.notifier).enableSimSlotFilter(0);
        await ref.read(simSlotConfigProvider.notifier).enableSimSlotFilter(1);
      case SmartPreset.quietFocus:
        await ref.read(remoteNumberFilterConfigProvider.notifier).updateConfig(
              remoteConfig.copyWith(enableRemoteNumberFilter: true),
            );
        await ref
            .read(timeInterceptorConfigProvider.notifier)
            .updateShouldIntercept(true);
        await ref
            .read(timeInterceptorConfigProvider.notifier)
            .updateDuration(60);
        await ref.read(localCountFilterConfigProvider.notifier).updateConfig(
              countConfig.copyWith(
                enableLocalCountFilter: true,
                countThreshold: 3,
              ),
            );
        await ref.read(simSlotConfigProvider.notifier).disableSimSlotFilter(0);
        await ref.read(simSlotConfigProvider.notifier).disableSimSlotFilter(1);
      case SmartPreset.custom:
        final isPro = ref.read(isVipUserProvider);
        if (!isPro) {
          setState(() => _selectedPreset = SmartPreset.balanced);
          _openSubscriptionSheet(false);
          return;
        }
        // Custom DIY mode preserves the user's individually tailored rule settings.
        break;
    }
  }

  void _openSubscriptionSheet(bool isSubscribed) {
    showProSubscriptionSheet(
      context,
      isSubscribed: isSubscribed,
      onSubscribe: () {
        debugPrint('CallShield monthly Pro enabled via commercialProvider');
        ref.read(commercialProvider.notifier).updatePurchasedStatus(true);
      },
      onCancel: () {
        debugPrint('CallShield monthly Pro paused via commercialProvider');
        ref.read(commercialProvider.notifier).updatePurchasedStatus(false);
      },
    );
  }

  Future<void> _watchRewardedAdForCloudSync() async {
    if (_hapticsEnabled) {
      HapticFeedback.selectionClick();
    }
    final adapter =
        defaultAdsHub.arbitrator.resolveAvailableAdapter(AdTrafficTier.tier1);
    if (adapter == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Rewarded video is unavailable right now. Subscribe Monthly Pro for unlimited Cloud Sync.',
            ),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
      return;
    }

    var rewarded = false;
    try {
      await AdsRewarded.show(
        onUserEarnedReward: (_) {
          rewarded = true;
        },
      );
    } catch (e) {
      debugPrint('CallShield rewarded ad error: $e');
    }

    if (rewarded && mounted) {
      final expiry = DateTime.now().add(const Duration(hours: 24));
      setState(() => _tempCloudUnlockUntil = expiry);
      try {
        await ref.read(configRepositoryProvider).saveConfig(
          _tempCloudUnlockPrefKey,
          {'iso': expiry.toIso8601String()},
        );
      } catch (e) {
        debugPrint('CallShield temp cloud unlock persist skipped: $e');
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Cloud Sync unlocked for 24 hours.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _applySimPolicy(SimPolicy policy) async {
    final notifier = ref.read(simSlotConfigProvider.notifier);
    switch (policy) {
      case SimPolicy.both:
        await notifier.enableSimSlotFilter(0);
        await notifier.enableSimSlotFilter(1);
      case SimPolicy.sim1:
        await notifier.enableSimSlotFilter(0);
        await notifier.disableSimSlotFilter(1);
      case SimPolicy.sim2:
        await notifier.disableSimSlotFilter(0);
        await notifier.enableSimSlotFilter(1);
    }
  }

  void _emitCrowdsourcingProposal({
    required String phoneNumber,
    required String actionType,
    required String label,
  }) {
    try {
      ref.read(appCoordinatorProvider).emit(
        'crowdsourcing_propose_item',
        {
          'domain': 'system_rule',
          'entityKey': phoneNumber,
          'payload': {
            'phoneNumber': phoneNumber,
            'actionType': actionType,
            'label': label,
          },
          'deviceId': 'callshield',
        },
      );
    } catch (e) {
      debugPrint('CallShield crowdsourcing propose skipped: $e');
    }
  }

  Future<void> _addRule(String number, String actionType) async {
    if (_hapticsEnabled) {
      HapticFeedback.lightImpact();
    }
    final rule = PhoneRuleEntity(
      id: 'cs_${DateTime.now().microsecondsSinceEpoch}',
      name: number,
      phoneNumber: number,
      actionType: actionType,
    );
    await ref.read(rulesProvider.notifier).addRule(rule);
    ref.invalidate(homeStatsProvider);
    _emitCrowdsourcingProposal(
      phoneNumber: number,
      actionType: actionType,
      label: number,
    );
  }

  Future<void> _deleteRule(String ruleId) async {
    await ref.read(rulesProvider.notifier).deleteRule(ruleId);
    ref.invalidate(homeStatsProvider);
  }

  Future<void> _setRuleForCaller(CallLogEntry entry, bool allow) async {
    if (_hapticsEnabled) {
      HapticFeedback.lightImpact();
    }
    final label = (entry.name != null && entry.name!.trim().isNotEmpty)
        ? entry.name!.trim()
        : entry.phoneNumber;
    final actionType =
        allow ? PhoneRuleEntity.actionAllow : PhoneRuleEntity.actionBlock;
    final rule = PhoneRuleEntity(
      id: 'cs_${DateTime.now().microsecondsSinceEpoch}',
      name: label,
      phoneNumber: entry.phoneNumber,
      actionType: actionType,
    );
    await ref.read(rulesProvider.notifier).addRule(rule);
    ref.invalidate(homeStatsProvider);
    _emitCrowdsourcingProposal(
      phoneNumber: entry.phoneNumber,
      actionType: actionType,
      label: label,
    );
  }

  void _showQuickCheckSheet(bool shieldEnabled, int activeRuleCount) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    CallProtectionService().clearCachedStatus();
    ref.invalidate(homeStatsProvider);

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
                    shieldEnabled
                        ? Icons.verified_user_rounded
                        : Icons.gpp_maybe_rounded,
                    color: shieldEnabled ? tokens.accent : tokens.warning,
                    size: 26,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    shieldEnabled ? 'Protection Ready' : 'Protection Paused',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: tokens.textPrimary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                '$activeRuleCount of 4 local defense rules are enabled. '
                'Core call screening operates completely on-device.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text('Done'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatCloudSubtitle(AsyncValue<Map<String, dynamic>> statusAsync) {
    return statusAsync.maybeWhen(
      data: (status) {
        final connected = status['connected'] == true;
        final serviceType = status['service_type']?.toString() ?? 'none';
        if (connected && serviceType != 'none') {
          return 'Connected · $serviceType';
        }
        return 'Ready to connect cloud drive';
      },
      orElse: () => 'Shared database & backup active',
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final themeMode = ref.watch(themeModeProvider);

    // Watch shared Riverpod providers with safe fallbacks for loading/error states
    final homeStatsAsync = ref.watch(homeStatsProvider);
    final callLogsAsync = ref.watch(callLogsProvider);
    final rulesAsync = ref.watch(rulesProvider);
    final remoteConfig =
        ref.watch(remoteNumberFilterConfigProvider).value ??
            const RemoteNumberFilterConfig();
    final timeConfig =
        ref.watch(timeInterceptorConfigProvider).value ??
            const TimeInterceptorConfig();
    final countConfig =
        ref.watch(localCountFilterConfigProvider).value ??
            const LocalCountFilterConfig();
    final simConfig =
        ref.watch(simSlotConfigProvider).value ?? const SimSlotConfigState();
    final selectedCountryCodes =
        ref.watch(selectedCountriesProvider).value ?? const <String>[];
    final loadedPluginCount =
        (ref.watch(pluginsProvider).value ?? const []).length;
    final isMonthlySubscribed = ref.watch(isVipUserProvider);
    final cloudStatusAsync = isMonthlySubscribed
        ? ref.watch(cloudSyncStatusProvider)
        : const AsyncValue<Map<String, dynamic>>.loading();

    final shieldEnabled = _manualShieldOverride ??
        (homeStatsAsync.value?.isProtectionActive ?? true);

    final remoteFilterEnabled = remoteConfig.enableRemoteNumberFilter;
    final timeInterceptionEnabled = timeConfig.shouldIntercept;
    final timeWindowMinutes = timeConfig.duration.inMinutes;
    final countFilterEnabled = countConfig.enableLocalCountFilter;
    final frequencyThreshold = countConfig.countThreshold;
    final sim1Enabled = simConfig.simSlotFilterEnabled[0] ?? false;
    final sim2Enabled = simConfig.simSlotFilterEnabled[1] ?? false;
    final simRulesEnabled = sim1Enabled || sim2Enabled;
    final simPolicy = _deriveSimPolicy(sim1Enabled, sim2Enabled);

    final activeRuleCount = [
      remoteFilterEnabled,
      timeInterceptionEnabled,
      countFilterEnabled,
      simRulesEnabled,
    ].where((e) => e).length;

    final allRules = rulesAsync.value ?? const <PhoneRuleEntity>[];
    final blockRules = allRules.where((r) => r.isBlockAction).toList();
    final allowRules = allRules.where((r) => r.isAllowAction).toList();

    final callLogs = callLogsAsync.value ?? const <CallLogEntry>[];
    final blockedTodayCount = homeStatsAsync.value?.todayBlocked ??
        callLogs.where(isCallLogBlocked).length;
    final weeklyBlockedCount = homeStatsAsync.value?.weeklyBlocked ??
        callLogs.where(isCallLogBlocked).length;

    final protectionScore = computeProtectionScore(
      shieldEnabled: shieldEnabled,
      remoteFilterEnabled: remoteFilterEnabled,
      timeInterceptionEnabled: timeInterceptionEnabled,
      countFilterEnabled: countFilterEnabled,
      simRulesEnabled: simRulesEnabled,
      isMonthlySubscribed: isMonthlySubscribed,
    );

    return PopScope(
      canPop: _currentIndex == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        if (_currentIndex != 0) {
          if (_hapticsEnabled) {
            HapticFeedback.selectionClick();
          }
          setState(() => _currentIndex = 0);
        }
      },
      child: Scaffold(
      appBar: AppBar(
        titleSpacing: 16,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: tokens.accent.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: tokens.accent.withValues(alpha: 0.35),
                ),
              ),
              child: Icon(
                Icons.shield_rounded,
                size: 18,
                color: tokens.accent,
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                'Pyro Call Shield',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: tokens.textPrimary,
                  letterSpacing: -0.2,
                ),
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            key: const Key('appbar_lookup_button'),
            tooltip: 'Look up number',
            onPressed: () => showNumberLookupSheet(
              context,
              onAddRule: _addRule,
            ),
            icon: Icon(
              Icons.search_rounded,
              color: tokens.textPrimary,
              size: 22,
            ),
          ),
          if (isMonthlySubscribed)
            const Padding(
              padding: EdgeInsets.only(right: 16),
              child: ProBadge(),
            )
          else
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: InkWell(
                key: const Key('appbar_go_pro_button'),
                borderRadius: BorderRadius.circular(999),
                onTap: () => _openSubscriptionSheet(isMonthlySubscribed),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: tokens.proGoldSurface,
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: tokens.proGold.withValues(alpha: 0.55),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome,
                        size: 13,
                        color: tokens.proGold,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Go Pro',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: tokens.proGold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: IndexedStack(
              index: _currentIndex,
              children: [
                ShieldTab(
                  shieldEnabled: shieldEnabled,
                  protectionScore: protectionScore,
                  selectedPreset: _selectedPreset,
                  blockedToday: blockedTodayCount,
                  weeklyBlocked: weeklyBlockedCount,
                  activeRuleCount: activeRuleCount,
                  totalRules: 4,
                  expectedCallMinutes: _expectedCallMinutes,
                  isMonthlySubscribed: isMonthlySubscribed,
                  overlayEnabled: _overlayEnabled,
                  onToggleShield: (v) {
                    if (_hapticsEnabled) {
                      HapticFeedback.mediumImpact();
                    }
                    setState(() => _manualShieldOverride = v);
                  },
                  onSelectPreset: _applyPreset,
                  onSetExpectedCallMinutes: _setExpectedCallMinutes,
                  onOpenRules: () => setState(() => _currentIndex = 1),
                  onOpenSettings: () => setState(() => _currentIndex = 3),
                  onOpenUpgrade: () =>
                      _openSubscriptionSheet(isMonthlySubscribed),
                  onQuickCheck: () =>
                      _showQuickCheckSheet(shieldEnabled, activeRuleCount),
                  onShareWeeklyReceipt: () => showShieldReceiptSheet(
                    context,
                    weeklyBlocked: weeklyBlockedCount,
                    blockedToday: blockedTodayCount,
                    score: protectionScore,
                    presetLabel: _selectedPreset.label,
                    isPro: isMonthlySubscribed,
                    hapticsEnabled: _hapticsEnabled,
                    onUpgradePro: () =>
                        _openSubscriptionSheet(isMonthlySubscribed),
                  ),
                ),
                RulesTab(
                  selectedPreset: _selectedPreset,
                  remoteFilterEnabled: remoteFilterEnabled,
                  timeInterceptionEnabled: timeInterceptionEnabled,
                  timeWindowMinutes: timeWindowMinutes,
                  countFilterEnabled: countFilterEnabled,
                  frequencyThreshold: frequencyThreshold,
                  simRulesEnabled: simRulesEnabled,
                  simPolicy: simPolicy,
                  blockRules: blockRules,
                  allowRules: allowRules,
                  onRemoteFilterChanged: (v) => ref
                      .read(remoteNumberFilterConfigProvider.notifier)
                      .updateConfig(
                        remoteConfig.copyWith(enableRemoteNumberFilter: v),
                      ),
                  onTimeInterceptionChanged: (v) => ref
                      .read(timeInterceptorConfigProvider.notifier)
                      .updateShouldIntercept(v),
                  onTimeWindowMinutesChanged: (m) => ref
                      .read(timeInterceptorConfigProvider.notifier)
                      .updateDuration(m),
                  onCountFilterChanged: (v) => ref
                      .read(localCountFilterConfigProvider.notifier)
                      .updateConfig(
                        countConfig.copyWith(enableLocalCountFilter: v),
                      ),
                  onFrequencyThresholdChanged: (t) {
                    if (_hapticsEnabled) {
                      HapticFeedback.selectionClick();
                    }
                    ref
                        .read(localCountFilterConfigProvider.notifier)
                        .updateConfig(
                          countConfig.copyWith(countThreshold: t),
                        );
                  },
                  onSimRulesChanged: (v) {
                    final notifier = ref.read(simSlotConfigProvider.notifier);
                    if (v) {
                      notifier.enableSimSlotFilter(0);
                      notifier.enableSimSlotFilter(1);
                    } else {
                      notifier.disableSimSlotFilter(0);
                      notifier.disableSimSlotFilter(1);
                    }
                  },
                  onSimPolicyChanged: _applySimPolicy,
                  onAddRule: _addRule,
                  onDeleteRule: _deleteRule,
                ),
                ActivityTab(
                  selectedFilter: _activityFilter,
                  entries: callLogs,
                  isLoading: callLogsAsync.isLoading,
                  isPro: isMonthlySubscribed,
                  onFilterChanged: (f) => setState(() => _activityFilter = f),
                  onSetRuleForCaller: _setRuleForCaller,
                  onOpenUpgrade: () =>
                      _openSubscriptionSheet(isMonthlySubscribed),
                ),
                SettingsTab(
                  isMonthlySubscribed: isMonthlySubscribed,
                  tempCloudUnlockUntil: _tempCloudUnlockUntil,
                  overlayEnabled: _overlayEnabled,
                  notifyBlockedEnabled: _notifyBlockedEnabled,
                  hapticsEnabled: _hapticsEnabled,
                  logRetention: _logRetention,
                  activeRuleCount: activeRuleCount,
                  blockRuleCount: blockRules.length,
                  allowRuleCount: allowRules.length,
                  selectedCountryCount: selectedCountryCodes.length,
                  pluginCount: loadedPluginCount,
                  themeMode: themeMode,
                  cloudStatusSubtitle: _formatCloudSubtitle(cloudStatusAsync),
                  onOpenSubscription: () =>
                      _openSubscriptionSheet(isMonthlySubscribed),
                  onWatchAdUnlockCloud: _watchRewardedAdForCloudSync,
                  onOpenRules: () => setState(() => _currentIndex = 1),
                  onOpenCountryDatabases: () =>
                      showCountryDatabasesSheet(context),
                  onOpenPlugins: () => showPluginsSheet(context),
                  onRestoreSubscription: _restoreSubscription,
                  onOverlayChanged: _setOverlayPreference,
                  onNotifyBlockedChanged: _setNotifyBlockedPreference,
                  onHapticsChanged: _setHapticsPreference,
                  onLogRetentionChanged: _setLogRetentionPreference,
                  onThemeModeChanged: (mode) =>
                      ref.read(themeModeProvider.notifier).setThemeMode(mode),
                ),
              ],
            ),
          ),
          if (!isMonthlySubscribed)
            AdBannerStrip(
              onUpgradeTap: () => _openSubscriptionSheet(isMonthlySubscribed),
            ),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(top: BorderSide(color: tokens.border, width: 1)),
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            if (_hapticsEnabled && index != _currentIndex) {
              HapticFeedback.selectionClick();
            }
            setState(() => _currentIndex = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.shield_outlined),
              selectedIcon: Icon(Icons.shield_rounded),
              label: 'Shield',
            ),
            NavigationDestination(
              icon: Icon(Icons.rule_outlined),
              selectedIcon: Icon(Icons.rule_rounded),
              label: 'Rules',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history_rounded),
              label: 'Activity',
            ),
            NavigationDestination(
              icon: Icon(Icons.tune_outlined),
              selectedIcon: Icon(Icons.tune_rounded),
              label: 'Settings',
            ),
          ],
        ),
      ),
    ),
    );
  }
}
