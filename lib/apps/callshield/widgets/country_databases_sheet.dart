import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:world_countries/world_countries.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';
import 'package:yourcallyourrule/features/country_database/provider/country_selection_provider.dart';
import 'package:yourcallyourrule/features/country_database/services/country_data_service.dart';
import 'package:yourcallyourrule/features/country_database/services/download_status_service.dart';

const List<String> _kPopularCountryCodes = [
  'US',
  'GB',
  'CA',
  'AU',
  'DE',
  'FR',
  'JP',
  'CN',
  'IN',
];

/// Opens a calm, searchable modal bottom sheet for selecting & downloading country databases.
Future<void> showCountryDatabasesSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => const _CountryDatabasesSheet(),
  );
}

class _CountryDatabasesSheet extends ConsumerStatefulWidget {
  const _CountryDatabasesSheet();

  @override
  ConsumerState<_CountryDatabasesSheet> createState() =>
      _CountryDatabasesSheetState();
}

class _CountryDatabasesSheetState
    extends ConsumerState<_CountryDatabasesSheet> {
  final _searchController = TextEditingController();
  String _query = '';
  Set<String> _downloadedCodes = {};
  final Set<String> _busyCodes = {};

  @override
  void initState() {
    super.initState();
    _loadDownloadedStatus();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadDownloadedStatus() async {
    try {
      final list = await ref
          .read(downloadStatusServiceProvider)
          .getDownloadedCountries();
      if (!mounted) return;
      setState(() => _downloadedCodes = list.toSet());
    } catch (e) {
      debugPrint('CallShield downloaded countries read skipped: $e');
    }
  }

  Future<void> _toggleCountry(String code, bool isSelected) async {
    setState(() => _busyCodes.add(code));
    try {
      final selectionNotifier = ref.read(selectedCountriesProvider.notifier);
      final dataService = ref.read(countryDataServiceProvider);
      final statusService = ref.read(downloadStatusServiceProvider);

      if (isSelected) {
        await selectionNotifier.removeCountry(code);
        try {
          await dataService.removeCountryData(code);
        } catch (e) {
          debugPrint('CallShield country data remove skipped ($code): $e');
        }
        await statusService.unmarkAsDownloaded(code);
        if (mounted) {
          setState(() => _downloadedCodes.remove(code));
        }
      } else {
        await selectionNotifier.addCountry(code);
        try {
          await dataService.downloadCountryData(code);
          await statusService.markAsDownloaded(code);
          if (mounted) {
            setState(() => _downloadedCodes.add(code));
          }
        } catch (e) {
          debugPrint('CallShield country data download skipped ($code): $e');
        }
      }
    } catch (e) {
      debugPrint('CallShield toggleCountry error ($code): $e');
    } finally {
      if (mounted) {
        setState(() => _busyCodes.remove(code));
      }
    }
  }

  List<WorldCountry> _filteredCountries() {
    final all = WorldCountry.list;
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) {
      final popular = all
          .where((c) => _kPopularCountryCodes.contains(c.codeShort))
          .toList()
        ..sort(
          (a, b) => _kPopularCountryCodes
              .indexOf(a.codeShort)
              .compareTo(_kPopularCountryCodes.indexOf(b.codeShort)),
        );
      return popular;
    }
    return all.where((c) {
      return c.name.common.toLowerCase().contains(q) ||
          c.codeShort.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final selectedCodes =
        (ref.watch(selectedCountriesProvider).value ?? const <String>[])
            .toSet();
    final countries = _filteredCountries();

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
                    color: tokens.accent.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.public_rounded,
                    color: tokens.accent,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Country Databases',
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: tokens.textPrimary,
                        ),
                      ),
                      Text(
                        'Choose regions for offline spam & caller lookup',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: tokens.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            TextField(
              key: const Key('country_search_input'),
              controller: _searchController,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: 'Search country or code (e.g. US, Japan)',
                prefixIcon: Icon(
                  Icons.search_rounded,
                  size: 18,
                  color: tokens.textMuted,
                ),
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
            const SizedBox(height: 10),
            Text(
              _query.trim().isEmpty
                  ? 'Popular regions (${selectedCodes.length} selected)'
                  : '${countries.length} matches',
              style: CallShieldColors.tabular(
                theme.textTheme.labelSmall?.copyWith(
                  color: tokens.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 300),
              child: Material(
                color: tokens.surfaceElevated,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(color: tokens.border),
                ),
                clipBehavior: Clip.antiAlias,
                child: countries.isEmpty
                    ? Padding(
                        padding: const EdgeInsets.all(20),
                        child: Center(
                          child: Text(
                            'No matching countries.',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: tokens.textSecondary,
                            ),
                          ),
                        ),
                      )
                    : ListView.separated(
                        shrinkWrap: true,
                        itemCount: countries.length,
                        separatorBuilder: (_, _) =>
                            Divider(height: 1, color: tokens.border),
                        itemBuilder: (_, index) {
                          final country = countries[index];
                          final code = country.codeShort;
                          final isSelected = selectedCodes.contains(code);
                          final isDownloaded = _downloadedCodes.contains(code);
                          final isBusy = _busyCodes.contains(code);

                          return ListTile(
                            key: Key('country_row_$code'),
                            dense: true,
                            leading: Text(
                              country.emoji,
                              style: const TextStyle(fontSize: 22),
                            ),
                            title: Text(
                              country.name.common,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: tokens.textPrimary,
                              ),
                            ),
                            subtitle: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  code,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                    color: tokens.textMuted,
                                  ),
                                ),
                                if (isDownloaded) ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 1,
                                    ),
                                    decoration: BoxDecoration(
                                      color: tokens.safe.withValues(alpha: 0.14),
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      'READY',
                                      style: TextStyle(
                                        fontSize: 9,
                                        fontWeight: FontWeight.w800,
                                        color: tokens.safe,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            trailing: isBusy
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : TextButton(
                                    onPressed: () =>
                                        _toggleCountry(code, isSelected),
                                    style: TextButton.styleFrom(
                                      foregroundColor: isSelected
                                          ? tokens.danger
                                          : tokens.accent,
                                    ),
                                    child: Text(
                                      isSelected ? 'Remove' : 'Download',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12,
                                      ),
                                    ),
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
