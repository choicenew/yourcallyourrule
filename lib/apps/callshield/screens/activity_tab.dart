import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pyro_ads_hub/pyro_ads_hub.dart';
import 'package:pyro_ads_protocol/pyro_ads_protocol.dart';
import 'package:pyro_phone_call_history_protocol/pyro_phone_call_history_protocol.dart';
import 'package:yourcallyourrule/apps/callshield/models/callshield_models.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// Tab 3: Real call activity log backed by `callLogsProvider` with inline
/// native ads for Free tier via `pyro_ads_hub`.
class ActivityTab extends StatelessWidget {
  final CallActivityFilter selectedFilter;
  final List<CallLogEntry> entries;
  final bool isLoading;
  final bool isPro;
  final ValueChanged<CallActivityFilter> onFilterChanged;
  final void Function(CallLogEntry entry, bool allow) onSetRuleForCaller;
  final VoidCallback? onOpenUpgrade;

  const ActivityTab({
    super.key,
    required this.selectedFilter,
    required this.entries,
    this.isLoading = false,
    this.isPro = false,
    required this.onFilterChanged,
    required this.onSetRuleForCaller,
    this.onOpenUpgrade,
  });

  List<CallLogEntry> get _filteredEntries {
    switch (selectedFilter) {
      case CallActivityFilter.all:
        return entries;
      case CallActivityFilter.blocked:
        return entries.where(isCallLogBlocked).toList();
      case CallActivityFilter.allowed:
        return entries.where((e) => !isCallLogBlocked(e)).toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final filtered = _filteredEntries;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Activity',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: tokens.textPrimary,
                        letterSpacing: -0.4,
                      ),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: tokens.surfaceElevated,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: tokens.border),
                    ),
                    child: Text(
                      '${filtered.length} ${filtered.length == 1 ? 'call' : 'calls'}',
                      style: CallShieldColors.tabular(
                        theme.textTheme.labelSmall?.copyWith(
                          color: tokens.textMuted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Segmented Filter Pill
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: tokens.surfaceElevated,
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: tokens.border),
                ),
                child: Row(
                  children: CallActivityFilter.values.map((filter) {
                    final active = filter == selectedFilter;
                    return Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeOutCubic,
                        decoration: BoxDecoration(
                          color: active ? tokens.surface : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                          border: active
                              ? Border.all(
                                  color: tokens.accent.withValues(alpha: 0.45),
                                )
                              : null,
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(999),
                            onTap: () => onFilterChanged(filter),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              child: Text(
                                filter.label,
                                textAlign: TextAlign.center,
                                style: theme.textTheme.labelMedium?.copyWith(
                                  fontWeight: active
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: active
                                      ? tokens.textPrimary
                                      : tokens.textSecondary,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: isLoading && entries.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : filtered.isEmpty
                  ? _EmptyActivityState(filterLabel: selectedFilter.label)
                  : Builder(
                      builder: (ctx) {
                        final showInlineAds = !isPro &&
                            defaultAdsHub.arbitrator
                                    .resolveAvailableAdapter(
                                        AdTrafficTier.tier1) !=
                                null;
                        const adInterval = 6;
                        final adCount =
                            showInlineAds ? filtered.length ~/ adInterval : 0;
                        final totalCount = filtered.length + adCount;

                        return ListView.separated(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                          itemCount: totalCount,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (ctx, index) {
                            if (showInlineAds &&
                                (index + 1) % (adInterval + 1) == 0) {
                              return Container(
                                key: ValueKey('activity_inline_ad_$index'),
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: tokens.surface,
                                  borderRadius: BorderRadius.circular(18),
                                  border: Border.all(color: tokens.border),
                                ),
                                child: const AdsNative(
                                  tier: AdTrafficTier.tier1,
                                  style: NativeStyle.small,
                                ),
                              );
                            }
                            final entryIndex = showInlineAds
                                ? index - (index ~/ (adInterval + 1))
                                : index;
                            final entry = filtered[entryIndex];
                            return _ActivityRow(
                              entry: entry,
                              onTap: () => _showDetailSheet(ctx, entry),
                            );
                          },
                        );
                      },
                    ),
        ),
      ],
    );
  }

  void _showDetailSheet(BuildContext context, CallLogEntry entry) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final blocked = isCallLogBlocked(entry);
    final accent = blocked ? tokens.danger : tokens.safe;
    final displayLabel =
        (entry.name != null && entry.name!.trim().isNotEmpty)
            ? entry.name!.trim()
            : 'Unknown Caller';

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
                      color: accent.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      blocked
                          ? Icons.phone_disabled_rounded
                          : Icons.phone_in_talk_rounded,
                      color: accent,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.phoneNumber,
                          style: CallShieldColors.tabular(
                            theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: tokens.textPrimary,
                            ),
                          ),
                        ),
                        Text(
                          '$displayLabel · ${entry.callType}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: tokens.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: tokens.surfaceElevated,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: tokens.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _DetailLine(
                      label: 'Decision',
                      value: blocked ? 'Blocked' : 'Allowed',
                    ),
                    const SizedBox(height: 8),
                    _DetailLine(
                      label: 'Time',
                      value: formatCallTimestamp(entry.timestamp),
                    ),
                    if (entry.location != null &&
                        entry.location!.trim().isNotEmpty) ...[
                      const SizedBox(height: 8),
                      _DetailLine(label: 'Location', value: entry.location!),
                    ],
                    if (entry.durationSeconds != null) ...[
                      const SizedBox(height: 8),
                      _DetailLine(
                        label: 'Duration',
                        value: '${entry.durationSeconds}s',
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(text: entry.phoneNumber),
                        );
                        Navigator.of(ctx).pop();
                      },
                      icon: const Icon(Icons.copy_rounded, size: 16),
                      label: const Text('Copy'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        onSetRuleForCaller(entry, blocked);
                        Navigator.of(ctx).pop();
                      },
                      icon: Icon(
                        blocked
                            ? Icons.check_circle_outline
                            : Icons.block_rounded,
                        size: 16,
                      ),
                      label: Text(
                        blocked ? 'Allow number' : 'Block number',
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ActivityRow extends StatelessWidget {
  final CallLogEntry entry;
  final VoidCallback onTap;

  const _ActivityRow({
    required this.entry,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final blocked = isCallLogBlocked(entry);
    final accent = blocked ? tokens.danger : tokens.safe;

    return Material(
      color: tokens.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: tokens.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  blocked
                      ? Icons.phone_disabled_rounded
                      : Icons.phone_in_talk_rounded,
                  size: 18,
                  color: accent,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.phoneNumber,
                      style: CallShieldColors.tabular(
                        theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: tokens.textPrimary,
                        ),
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: accent.withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            entry.callType,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: accent,
                            ),
                          ),
                        ),
                        if (entry.name != null && entry.name!.trim().isNotEmpty)
                          Text(
                            entry.name!.trim(),
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: tokens.textMuted,
                              fontSize: 10,
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    formatCallTimestamp(entry.timestamp),
                    style: CallShieldColors.tabular(
                      theme.textTheme.labelSmall?.copyWith(
                        color: tokens.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 16,
                    color: tokens.textMuted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  final String label;
  final String value;

  const _DetailLine({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    return Row(
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(color: tokens.textMuted),
        ),
        const Spacer(),
        Text(
          value,
          style: CallShieldColors.tabular(
            theme.textTheme.bodySmall?.copyWith(
              color: tokens.textPrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmptyActivityState extends StatelessWidget {
  final String filterLabel;

  const _EmptyActivityState({required this.filterLabel});

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: tokens.surfaceElevated,
                shape: BoxShape.circle,
                border: Border.all(color: tokens.border),
              ),
              child: Icon(
                Icons.call_received_rounded,
                size: 32,
                color: tokens.textMuted,
              ),
            ),
            const SizedBox(height: 14),
            Text(
              'No $filterLabel calls yet',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: tokens.textPrimary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Incoming & screened call logs will appear here automatically.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: tokens.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
