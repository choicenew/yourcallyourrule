import 'dart:io';
import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:yourcallyourrule/apps/callshield/services/shield_quotes_service.dart';
import 'package:yourcallyourrule/apps/callshield/theme/callshield_theme.dart';

/// Selectable visual templates for the shareable weekly receipt card.
enum ReceiptCardStyle {
  thermal('Thermal Receipt', Key('receipt_style_thermal')),
  obsidian('Obsidian Tech', Key('receipt_style_obsidian')),
  modern('Modern Minimal', Key('receipt_style_modern')),
  gold('Champagne Gold', Key('receipt_style_gold'));

  final String label;
  final Key chipKey;

  const ReceiptCardStyle(this.label, this.chipKey);
}

/// Opens the multi-style shareable Weekly Peace-of-Mind receipt sheet.
Future<void> showShieldReceiptSheet(
  BuildContext context, {
  required int weeklyBlocked,
  required int blockedToday,
  required int score,
  required String presetLabel,
  required bool isPro,
  bool hapticsEnabled = true,
  required VoidCallback onUpgradePro,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => _ShieldReceiptSheet(
      weeklyBlocked: weeklyBlocked,
      blockedToday: blockedToday,
      score: score,
      presetLabel: presetLabel,
      isPro: isPro,
      hapticsEnabled: hapticsEnabled,
      onUpgradePro: onUpgradePro,
    ),
  );
}

class _ShieldReceiptSheet extends StatefulWidget {
  final int weeklyBlocked;
  final int blockedToday;
  final int score;
  final String presetLabel;
  final bool isPro;
  final bool hapticsEnabled;
  final VoidCallback onUpgradePro;

  const _ShieldReceiptSheet({
    required this.weeklyBlocked,
    required this.blockedToday,
    required this.score,
    required this.presetLabel,
    required this.isPro,
    required this.hapticsEnabled,
    required this.onUpgradePro,
  });

  @override
  State<_ShieldReceiptSheet> createState() => _ShieldReceiptSheetState();
}

class _ShieldReceiptSheetState extends State<_ShieldReceiptSheet> {
  final GlobalKey _captureKey = GlobalKey();
  ReceiptCardStyle _selectedStyle = ReceiptCardStyle.thermal;
  String _quote = '';
  bool _hideWatermark = false;
  bool _isExporting = false;
  bool _didInitLocale = false;

  String get _languageCode =>
      Localizations.maybeLocaleOf(context)?.languageCode ?? 'en';

  bool get _isLockedGold =>
      _selectedStyle == ReceiptCardStyle.gold && !widget.isPro;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_didInitLocale) {
      _didInitLocale = true;
      _quote = ShieldQuotesService.instance.pickRandom(
        languageCode: _languageCode,
      );
    }
  }

  void _selectStyle(ReceiptCardStyle style) {
    if (_selectedStyle == style) return;
    if (widget.hapticsEnabled) {
      HapticFeedback.selectionClick();
    }
    setState(() => _selectedStyle = style);
  }

  void _shuffleQuote() {
    if (widget.hapticsEnabled) {
      HapticFeedback.selectionClick();
    }
    setState(() {
      _quote = ShieldQuotesService.instance.pickRandom(
        languageCode: _languageCode,
        exclude: _quote,
      );
    });
  }

  Future<void> _shareOrUnlock() async {
    if (_isLockedGold) {
      Navigator.of(context).pop();
      widget.onUpgradePro();
      return;
    }

    if (widget.hapticsEnabled) {
      HapticFeedback.lightImpact();
    }

    setState(() => _isExporting = true);
    String? savedPath;
    final minutesSaved = widget.weeklyBlocked * 2;
    final summary =
        'Pyro Call Shield · ${widget.weeklyBlocked} blocked this week · ~$minutesSaved min saved · Score ${widget.score}/100\n"$_quote"';

    try {
      await Clipboard.setData(ClipboardData(text: summary));
    } catch (e) {
      debugPrint('CallShield receipt clipboard copy skipped: $e');
    }

    try {
      final boundary = _captureKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary != null) {
        final image = await boundary.toImage(pixelRatio: 3.0);
        final byteData =
            await image.toByteData(format: ui.ImageByteFormat.png);
        if (byteData != null) {
          final bytes = byteData.buffer.asUint8List();
          final dir = await getTemporaryDirectory();
          final file = File(
            '${dir.path}/pyro_shield_receipt_${DateTime.now().millisecondsSinceEpoch}.png',
          );
          await file.writeAsBytes(bytes, flush: true);
          savedPath = file.path;
        }
      }
    } catch (e) {
      debugPrint('CallShield receipt PNG export skipped: $e');
    }

    if (!mounted) return;
    setState(() => _isExporting = false);
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          savedPath != null
              ? 'Receipt saved & summary copied to clipboard.'
              : 'Receipt summary copied to clipboard.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.shieldColors;
    final theme = Theme.of(context);
    final persona = ShieldPersona.fromStats(
      weeklyBlocked: widget.weeklyBlocked,
      score: widget.score,
      languageCode: _languageCode,
    );
    final showWatermark = !(widget.isPro && _hideWatermark);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Weekly Shield Receipt',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
                TextButton.icon(
                  key: const Key('receipt_shuffle_quote'),
                  onPressed: _shuffleQuote,
                  icon: const Icon(Icons.casino_outlined, size: 16),
                  label: const Text('Shuffle Quote'),
                  style: TextButton.styleFrom(
                    foregroundColor: tokens.accent,
                    visualDensity: VisualDensity.compact,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            // 4-Style Selector Pills
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ReceiptCardStyle.values.map((style) {
                  final selected = style == _selectedStyle;
                  final isGold = style == ReceiptCardStyle.gold;
                  final pillColor = isGold ? tokens.proGold : tokens.accent;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: InkWell(
                      key: style.chipKey,
                      borderRadius: BorderRadius.circular(999),
                      onTap: () => _selectStyle(style),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: selected
                              ? pillColor.withValues(alpha: 0.14)
                              : tokens.surfaceElevated,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: selected
                                ? pillColor.withValues(alpha: 0.6)
                                : tokens.border,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              style.label,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: selected
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: selected
                                    ? pillColor
                                    : tokens.textSecondary,
                              ),
                            ),
                            if (isGold) ...[
                              const SizedBox(width: 5),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 5,
                                  vertical: 1,
                                ),
                                decoration: BoxDecoration(
                                  color: tokens.proGold.withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  'PRO',
                                  style: TextStyle(
                                    fontSize: 8.5,
                                    fontWeight: FontWeight.w800,
                                    color: tokens.proGold,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Live Card Preview wrapped in RepaintBoundary
            RepaintBoundary(
              key: _captureKey,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                child: KeyedSubtree(
                  key: ValueKey('${_selectedStyle.name}-$showWatermark'),
                  child: switch (_selectedStyle) {
                    ReceiptCardStyle.thermal => _ThermalReceiptCard(
                        persona: persona,
                        weeklyBlocked: widget.weeklyBlocked,
                        blockedToday: widget.blockedToday,
                        score: widget.score,
                        presetLabel: widget.presetLabel,
                        quote: _quote,
                        showWatermark: showWatermark,
                      ),
                    ReceiptCardStyle.obsidian => _ObsidianTechCard(
                        persona: persona,
                        weeklyBlocked: widget.weeklyBlocked,
                        blockedToday: widget.blockedToday,
                        score: widget.score,
                        presetLabel: widget.presetLabel,
                        quote: _quote,
                        showWatermark: showWatermark,
                      ),
                    ReceiptCardStyle.modern => _ModernMinimalCard(
                        persona: persona,
                        weeklyBlocked: widget.weeklyBlocked,
                        blockedToday: widget.blockedToday,
                        score: widget.score,
                        presetLabel: widget.presetLabel,
                        quote: _quote,
                        showWatermark: showWatermark,
                      ),
                    ReceiptCardStyle.gold => _ChampagneGoldCard(
                        persona: persona,
                        weeklyBlocked: widget.weeklyBlocked,
                        blockedToday: widget.blockedToday,
                        score: widget.score,
                        presetLabel: widget.presetLabel,
                        quote: _quote,
                        showWatermark: showWatermark,
                        showProBadge: !widget.isPro,
                      ),
                  },
                ),
              ),
            ),

            if (widget.isPro) ...[
              const SizedBox(height: 10),
              SwitchListTile(
                key: const Key('receipt_hide_watermark_switch'),
                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
                dense: true,
                title: Text(
                  'Hide watermark',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: tokens.textPrimary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  'Export a clean brand-free receipt',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: tokens.textSecondary,
                  ),
                ),
                value: _hideWatermark,
                onChanged: (v) {
                  if (widget.hapticsEnabled) {
                    HapticFeedback.selectionClick();
                  }
                  setState(() => _hideWatermark = v);
                },
              ),
            ],
            const SizedBox(height: 16),

            // Share / Unlock CTA
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                key: const Key('receipt_share_button'),
                onPressed: _isExporting ? null : _shareOrUnlock,
                style: FilledButton.styleFrom(
                  backgroundColor:
                      _isLockedGold ? tokens.proGold : tokens.accent,
                  foregroundColor: _isLockedGold
                      ? const Color(0xFF1A1405)
                      : (theme.brightness == Brightness.dark
                          ? const Color(0xFF041411)
                          : Colors.white),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: _isExporting
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Icon(
                        _isLockedGold
                            ? Icons.workspace_premium_rounded
                            : Icons.ios_share_rounded,
                        size: 18,
                      ),
                label: Text(
                  _isLockedGold ? 'Unlock with Pro' : 'Share Card',
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ThermalReceiptCard extends StatelessWidget {
  final ShieldPersona persona;
  final int weeklyBlocked;
  final int blockedToday;
  final int score;
  final String presetLabel;
  final String quote;
  final bool showWatermark;

  const _ThermalReceiptCard({
    required this.persona,
    required this.weeklyBlocked,
    required this.blockedToday,
    required this.score,
    required this.presetLabel,
    required this.quote,
    required this.showWatermark,
  });

  @override
  Widget build(BuildContext context) {
    const paper = Color(0xFFF7F3E8);
    const ink = Color(0xFF1E2226);
    const muted = Color(0xFF6B6E73);
    const stampRed = Color(0xFFB9382C);
    final minutesSaved = weeklyBlocked * 2;
    const mono = TextStyle(fontFamily: 'monospace', color: ink);

    return CustomPaint(
      painter: const _SawtoothReceiptPainter(color: paper),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(22, 24, 22, 26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'WEEKLY RECEIPT',
                        style: mono.copyWith(
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        persona.title.toUpperCase(),
                        style: mono.copyWith(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: muted,
                          letterSpacing: 1.0,
                        ),
                      ),
                    ],
                  ),
                ),
                Transform.rotate(
                  angle: -0.10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: stampRed, width: 1.5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'PROTECTED',
                      style: mono.copyWith(
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        color: stampRed,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const _DashedDivider(color: muted),
            const SizedBox(height: 12),
            _ReceiptLine(
              label: 'CALLS BLOCKED (7D)',
              value: '$weeklyBlocked',
              style: mono,
            ),
            const SizedBox(height: 6),
            _ReceiptLine(
              label: 'BLOCKED TODAY',
              value: '$blockedToday',
              style: mono,
            ),
            const SizedBox(height: 6),
            _ReceiptLine(
              label: 'TIME SAVED',
              value: '~$minutesSaved MIN',
              style: mono,
            ),
            const SizedBox(height: 6),
            _ReceiptLine(
              label: 'DEFENSE SCORE',
              value: '$score / 100',
              style: mono,
            ),
            const SizedBox(height: 6),
            _ReceiptLine(
              label: 'PRESET MODE',
              value: presetLabel.toUpperCase(),
              style: mono,
            ),
            const SizedBox(height: 12),
            const _DashedDivider(color: muted),
            const SizedBox(height: 12),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: Text(
                '"$quote"',
                key: ValueKey(quote),
                textAlign: TextAlign.center,
                style: mono.copyWith(
                  fontSize: 11.5,
                  height: 1.45,
                  fontStyle: FontStyle.italic,
                  color: ink.withValues(alpha: 0.88),
                ),
              ),
            ),
            const SizedBox(height: 14),
            const SizedBox(
              height: 28,
              width: double.infinity,
              child: CustomPaint(painter: _BarcodePainter(color: ink)),
            ),
            if (showWatermark) ...[
              const SizedBox(height: 8),
              Text(
                'PYRO CALL SHIELD',
                textAlign: TextAlign.center,
                style: mono.copyWith(
                  fontSize: 9.5,
                  color: muted,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.6,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ObsidianTechCard extends StatelessWidget {
  final ShieldPersona persona;
  final int weeklyBlocked;
  final int blockedToday;
  final int score;
  final String presetLabel;
  final String quote;
  final bool showWatermark;

  const _ObsidianTechCard({
    required this.persona,
    required this.weeklyBlocked,
    required this.blockedToday,
    required this.score,
    required this.presetLabel,
    required this.quote,
    required this.showWatermark,
  });

  @override
  Widget build(BuildContext context) {
    const bg = Color(0xFF0A0F14);
    const emerald = Color(0xFF00D4AA);
    const cyan = Color(0xFF38BDF8);
    final minutesSaved = weeklyBlocked * 2;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: emerald.withValues(alpha: 0.45), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: emerald.withValues(alpha: 0.14),
            blurRadius: 20,
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          const Positioned(
            right: -36,
            top: -36,
            child: SizedBox(
              width: 150,
              height: 150,
              child: CustomPaint(
                painter: _ReceiptRadarPainter(
                  primary: emerald,
                  secondary: cyan,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: emerald.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(color: emerald.withValues(alpha: 0.35)),
                  ),
                  child: Text(
                    persona.title.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      color: emerald,
                      letterSpacing: 0.9,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$weeklyBlocked',
                      style: CallShieldColors.tabular(
                        const TextStyle(
                          fontSize: 40,
                          height: 1.0,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFFF1F5F9),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 6),
                      child: Text(
                        'blocked this week',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFF94A3B8),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _MiniMetricPill(
                      label: '~$minutesSaved min saved',
                      color: emerald,
                      bg: const Color(0xFF111820),
                    ),
                    _MiniMetricPill(
                      label: 'Score $score/100',
                      color: cyan,
                      bg: const Color(0xFF111820),
                    ),
                    _MiniMetricPill(
                      label: presetLabel,
                      color: const Color(0xFF94A3B8),
                      bg: const Color(0xFF111820),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: Text(
                    '"$quote"',
                    key: ValueKey(quote),
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.45,
                      color: Color(0xFFE2E8F0),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (showWatermark) ...[
                  const SizedBox(height: 16),
                  const Row(
                    children: [
                      Icon(Icons.shield_rounded, size: 14, color: emerald),
                      SizedBox(width: 6),
                      Text(
                        'PYRO CALL SHIELD',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF64748B),
                          letterSpacing: 1.2,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ModernMinimalCard extends StatelessWidget {
  final ShieldPersona persona;
  final int weeklyBlocked;
  final int blockedToday;
  final int score;
  final String presetLabel;
  final String quote;
  final bool showWatermark;

  const _ModernMinimalCard({
    required this.persona,
    required this.weeklyBlocked,
    required this.blockedToday,
    required this.score,
    required this.presetLabel,
    required this.quote,
    required this.showWatermark,
  });

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF0F172A);
    const muted = Color(0xFF64748B);
    const accent = Color(0xFF059669);
    final minutesSaved = weeklyBlocked * 2;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFDCE4EC), width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            persona.title.toUpperCase(),
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w800,
              color: accent,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$minutesSaved',
                      style: CallShieldColors.tabular(
                        const TextStyle(
                          fontSize: 42,
                          height: 1.0,
                          fontWeight: FontWeight.w800,
                          color: ink,
                          letterSpacing: -1.0,
                        ),
                      ),
                    ),
                    const Text(
                      'min saved',
                      style: TextStyle(
                        fontSize: 12,
                        color: muted,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              Container(width: 1, height: 42, color: const Color(0xFFDCE4EC)),
              const SizedBox(width: 18),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '$score',
                    style: CallShieldColors.tabular(
                      const TextStyle(
                        fontSize: 28,
                        height: 1.05,
                        fontWeight: FontWeight.w700,
                        color: ink,
                      ),
                    ),
                  ),
                  Text(
                    '$weeklyBlocked blocked · $presetLabel',
                    style: CallShieldColors.tabular(
                      const TextStyle(fontSize: 10.5, color: muted),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(height: 2, width: 32, color: accent),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 220),
            child: Text(
              quote,
              key: ValueKey(quote),
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.48,
                color: ink,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (showWatermark) ...[
            const SizedBox(height: 16),
            const Text(
              'Pyro Call Shield',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: muted,
                letterSpacing: 0.4,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ChampagneGoldCard extends StatelessWidget {
  final ShieldPersona persona;
  final int weeklyBlocked;
  final int blockedToday;
  final int score;
  final String presetLabel;
  final String quote;
  final bool showWatermark;
  final bool showProBadge;

  const _ChampagneGoldCard({
    required this.persona,
    required this.weeklyBlocked,
    required this.blockedToday,
    required this.score,
    required this.presetLabel,
    required this.quote,
    required this.showWatermark,
    required this.showProBadge,
  });

  @override
  Widget build(BuildContext context) {
    const gold = Color(0xFFE8C56E);
    const goldSoft = Color(0xFFF6E3A6);
    final minutesSaved = weeklyBlocked * 2;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(1.5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(23),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [gold, Color(0xFF5D4B23), goldSoft],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(21.5),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF14181F), Color(0xFF211B11)],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome, size: 14, color: gold),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    persona.title.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      color: gold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                if (showProBadge)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: gold.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: gold.withValues(alpha: 0.45)),
                    ),
                    child: const Text(
                      'PRO',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        color: gold,
                        letterSpacing: 0.8,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  '$weeklyBlocked',
                  style: CallShieldColors.tabular(
                    const TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.w800,
                      color: goldSoft,
                      height: 1.0,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'blocked · ~$minutesSaved min saved',
                  style: CallShieldColors.tabular(
                    const TextStyle(
                      fontSize: 12,
                      color: Color(0xFFD6CBAE),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'Score $score / 100 · $presetLabel preset',
              style: CallShieldColors.tabular(
                TextStyle(
                  fontSize: 11,
                  color: gold.withValues(alpha: 0.82),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 14),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: Text(
                '"$quote"',
                key: ValueKey(quote),
                style: const TextStyle(
                  fontSize: 13,
                  height: 1.48,
                  color: Color(0xFFF8F4EA),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            if (showWatermark) ...[
              const SizedBox(height: 16),
              const Row(
                children: [
                  Icon(Icons.workspace_premium_rounded, size: 14, color: gold),
                  SizedBox(width: 6),
                  Text(
                    'PYRO CALL SHIELD · EDITION',
                    style: TextStyle(
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF9F9276),
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ReceiptLine extends StatelessWidget {
  final String label;
  final String value;
  final TextStyle style;

  const _ReceiptLine({
    required this.label,
    required this.value,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: style.copyWith(fontSize: 11, fontWeight: FontWeight.w600),
          ),
        ),
        Text(
          value,
          style: CallShieldColors.tabular(
            style.copyWith(fontSize: 11.5, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}

class _MiniMetricPill extends StatelessWidget {
  final String label;
  final Color color;
  final Color bg;

  const _MiniMetricPill({
    required this.label,
    required this.color,
    required this.bg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: CallShieldColors.tabular(
          TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, color: color),
        ),
      ),
    );
  }
}

class _DashedDivider extends StatelessWidget {
  final Color color;
  const _DashedDivider({required this.color});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        final count = (constraints.maxWidth / 8).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(
            count,
            (_) => Container(width: 4, height: 1, color: color.withValues(alpha: 0.55)),
          ),
        );
      },
    );
  }
}

class _SawtoothReceiptPainter extends CustomPainter {
  final Color color;
  const _SawtoothReceiptPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    const toothWidth = 10.0;
    const toothHeight = 6.0;
    final path = Path()..moveTo(0, toothHeight);

    for (double x = 0; x < size.width; x += toothWidth) {
      path.lineTo(x + toothWidth / 2, 0);
      path.lineTo(math.min(x + toothWidth, size.width), toothHeight);
    }
    path.lineTo(size.width, size.height - toothHeight);
    for (double x = size.width; x > 0; x -= toothWidth) {
      path.lineTo(x - toothWidth / 2, size.height);
      path.lineTo(math.max(x - toothWidth, 0), size.height - toothHeight);
    }
    path.close();

    canvas.drawShadow(path, Colors.black.withValues(alpha: 0.16), 8, false);
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _SawtoothReceiptPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _BarcodePainter extends CustomPainter {
  final Color color;
  const _BarcodePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color.withValues(alpha: 0.85);
    const pattern = [2, 1, 1, 2, 3, 1, 1, 1, 2, 1, 2, 2, 1, 3, 1, 1, 2, 1, 2, 1];
    double x = 0;
    final unit = size.width / pattern.fold<int>(0, (sum, v) => sum + v + 1);
    for (var i = 0; i < pattern.length; i++) {
      final w = pattern[i] * unit;
      if (i.isEven) {
        canvas.drawRect(Rect.fromLTWH(x, 0, w, size.height), paint);
      }
      x += w + unit;
    }
  }

  @override
  bool shouldRepaint(covariant _BarcodePainter oldDelegate) =>
      oldDelegate.color != color;
}

class _ReceiptRadarPainter extends CustomPainter {
  final Color primary;
  final Color secondary;
  const _ReceiptRadarPainter({
    required this.primary,
    required this.secondary,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (final factor in [0.35, 0.58, 0.82]) {
      paint.color = primary.withValues(alpha: 0.16);
      canvas.drawCircle(center, (size.width / 2) * factor, paint);
    }

    paint
      ..color = secondary.withValues(alpha: 0.32)
      ..strokeWidth = 2.0;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: size.width * 0.41),
      -math.pi * 0.25,
      math.pi * 0.55,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _ReceiptRadarPainter oldDelegate) => false;
}
