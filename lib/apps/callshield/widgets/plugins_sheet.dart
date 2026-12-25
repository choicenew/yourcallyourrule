import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pyro_phone_lookup_plugin_protocol/pyro_phone_lookup_plugin_protocol.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';
import 'package:yourcallyourrule/features/phone_plugin/providers/plugins_provider.dart';
import 'package:yourcallyourrule/features/phone_plugin/services/plugin_manager_service.dart';

/// Opens a sleek modal bottom sheet for managing lookup plugins backed by [pluginsProvider].
Future<void> showPluginsSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => const _PluginsSheet(),
  );
}

class _PluginsSheet extends ConsumerStatefulWidget {
  const _PluginsSheet();

  @override
  ConsumerState<_PluginsSheet> createState() => _PluginsSheetState();
}

class _PluginsSheetState extends ConsumerState<_PluginsSheet> {
  final _urlController = TextEditingController();
  bool _isInstalling = false;
  String? _statusMessage;

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  Future<void> _installFromUrl() async {
    final url = _urlController.text.trim();
    if (url.isEmpty) return;

    setState(() {
      _isInstalling = true;
      _statusMessage = null;
    });

    try {
      final manager = ref.read(pluginManagerServiceProvider);
      final added = await manager.addPluginFromUrl(url);
      ref.invalidate(pluginsProvider);
      if (!mounted) return;
      if (added != null) {
        _urlController.clear();
        setState(() {
          _isInstalling = false;
          _statusMessage = 'Installed ${added.name ?? 'plugin'}.';
        });
      } else {
        setState(() {
          _isInstalling = false;
          _statusMessage = 'Could not load plugin from that URL.';
        });
      }
    } catch (e) {
      debugPrint('CallShield plugin install failed: $e');
      if (!mounted) return;
      setState(() {
        _isInstalling = false;
        _statusMessage = 'Could not load plugin right now.';
      });
    }
  }

  Future<void> _deletePlugin(PluginSourceData plugin) async {
    try {
      await ref.read(pluginManagerServiceProvider).deletePlugin(plugin);
      ref.invalidate(pluginsProvider);
    } catch (e) {
      debugPrint('CallShield plugin delete failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final pluginsAsync = ref.watch(pluginsProvider);
    final plugins = pluginsAsync.value ?? const <PluginSourceData>[];

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          4,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(9),
                  decoration: BoxDecoration(
                    color: tokens.accentSecondary.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.extension_outlined,
                    color: tokens.accentSecondary,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Lookup Plugins',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: tokens.textPrimary,
                        ),
                      ),
                      Text(
                        'Extend caller ID with community lookup sources',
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
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const Key('plugin_url_input'),
                    controller: _urlController,
                    keyboardType: TextInputType.url,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _installFromUrl(),
                    decoration: InputDecoration(
                      hintText: 'Paste plugin URL (.js)',
                      isDense: true,
                      filled: true,
                      fillColor: tokens.surfaceElevated,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: tokens.border),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(color: tokens.border),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(
                  key: const Key('plugin_add_button'),
                  onPressed: _isInstalling ? null : _installFromUrl,
                  style: FilledButton.styleFrom(
                    backgroundColor: tokens.accent,
                    foregroundColor: theme.brightness == Brightness.dark
                        ? const Color(0xFF041411)
                        : Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 13,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: _isInstalling
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text(
                          'Add',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                ),
              ],
            ),
            if (_statusMessage != null) ...[
              const SizedBox(height: 8),
              Text(
                _statusMessage!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: tokens.textSecondary,
                ),
              ),
            ],
            const SizedBox(height: 16),
            if (pluginsAsync.isLoading && plugins.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
              )
            else if (plugins.isEmpty)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: tokens.surfaceElevated,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: tokens.border),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.extension_off_outlined,
                      size: 28,
                      color: tokens.textMuted,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'No plugins installed yet',
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: tokens.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Paste a trusted plugin link above to enhance caller lookup.',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: tokens.textSecondary,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            else
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 240),
                child: Material(
                  color: tokens.surfaceElevated,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: tokens.border),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: plugins.length,
                    separatorBuilder: (_, _) =>
                        Divider(height: 1, color: tokens.border),
                    itemBuilder: (_, index) {
                      final plugin = plugins[index];
                      return ListTile(
                        dense: true,
                        leading: Icon(
                          Icons.extension_rounded,
                          color: tokens.accent,
                          size: 20,
                        ),
                        title: Text(
                          plugin.name ?? 'Lookup Plugin',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: tokens.textPrimary,
                          ),
                        ),
                        subtitle: Text(
                          plugin.phoneNumber ?? 'Loaded script',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: tokens.textSecondary,
                            fontSize: 11,
                          ),
                        ),
                        trailing: IconButton(
                          tooltip: 'Remove plugin',
                          icon: Icon(
                            Icons.delete_outline_rounded,
                            size: 18,
                            color: tokens.textMuted,
                          ),
                          onPressed: () => _deletePlugin(plugin),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
