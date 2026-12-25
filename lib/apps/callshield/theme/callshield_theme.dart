import 'package:material_ui/material_ui.dart';

/// Semantic palette extension for Pyro Call Shield.
///
/// Dark mode uses deep obsidian/slate surfaces with emerald/cyan accents.
/// Light mode uses crisp porcelain surfaces with high-contrast emerald-teal.
@immutable
class CallShieldColors extends ThemeExtension<CallShieldColors> {
  final Color canvas;
  final Color surface;
  final Color surfaceElevated;
  final Color border;
  final Color borderStrong;
  final Color accent;
  final Color accentSecondary;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color danger;
  final Color safe;
  final Color warning;
  final Color proGold;
  final Color proGoldSurface;

  const CallShieldColors({
    required this.canvas,
    required this.surface,
    required this.surfaceElevated,
    required this.border,
    required this.borderStrong,
    required this.accent,
    required this.accentSecondary,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.danger,
    required this.safe,
    required this.warning,
    required this.proGold,
    required this.proGoldSurface,
  });

  static const CallShieldColors dark = CallShieldColors(
    canvas: Color(0xFF0A0F14),
    surface: Color(0xFF111820),
    surfaceElevated: Color(0xFF17212B),
    border: Color(0xFF22303F),
    borderStrong: Color(0xFF2F4255),
    accent: Color(0xFF00D4AA),
    accentSecondary: Color(0xFF38BDF8),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    textMuted: Color(0xFF64748B),
    danger: Color(0xFFFB7185),
    safe: Color(0xFF34D399),
    warning: Color(0xFFFBBF24),
    proGold: Color(0xFFE8C56E),
    proGoldSurface: Color(0xFF241E12),
  );

  static const CallShieldColors light = CallShieldColors(
    canvas: Color(0xFFF4F7FA),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFEAF0F6),
    border: Color(0xFFDCE4EC),
    borderStrong: Color(0xFFC5D1DD),
    accent: Color(0xFF059669),
    accentSecondary: Color(0xFF0284C7),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF64748B),
    danger: Color(0xFFE11D48),
    safe: Color(0xFF059669),
    warning: Color(0xFFD97706),
    proGold: Color(0xFF9A6E04),
    proGoldSurface: Color(0xFFFBF5E6),
  );

  /// Applies tabular numeral alignment for scores, stats, timestamps, and phone numbers.
  static TextStyle tabular(TextStyle? base) {
    return (base ?? const TextStyle()).copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  @override
  CallShieldColors copyWith({
    Color? canvas,
    Color? surface,
    Color? surfaceElevated,
    Color? border,
    Color? borderStrong,
    Color? accent,
    Color? accentSecondary,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? danger,
    Color? safe,
    Color? warning,
    Color? proGold,
    Color? proGoldSurface,
  }) {
    return CallShieldColors(
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      borderStrong: borderStrong ?? this.borderStrong,
      accent: accent ?? this.accent,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      danger: danger ?? this.danger,
      safe: safe ?? this.safe,
      warning: warning ?? this.warning,
      proGold: proGold ?? this.proGold,
      proGoldSurface: proGoldSurface ?? this.proGoldSurface,
    );
  }

  @override
  CallShieldColors lerp(ThemeExtension<CallShieldColors>? other, double t) {
    if (other is! CallShieldColors) return this;
    return CallShieldColors(
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      borderStrong: Color.lerp(borderStrong, other.borderStrong, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      safe: Color.lerp(safe, other.safe, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      proGold: Color.lerp(proGold, other.proGold, t)!,
      proGoldSurface: Color.lerp(proGoldSurface, other.proGoldSurface, t)!,
    );
  }
}

extension CallShieldThemeX on BuildContext {
  CallShieldColors get shieldColors =>
      Theme.of(this).extension<CallShieldColors>() ??
      (Theme.of(this).brightness == Brightness.dark
          ? CallShieldColors.dark
          : CallShieldColors.light);
}

class CallShieldTheme {
  CallShieldTheme._();

  static final ThemeData light = _buildTheme(
    brightness: Brightness.light,
    tokens: CallShieldColors.light,
  );

  static final ThemeData dark = _buildTheme(
    brightness: Brightness.dark,
    tokens: CallShieldColors.dark,
  );

  static ThemeData _buildTheme({
    required Brightness brightness,
    required CallShieldColors tokens,
  }) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: tokens.accent,
      brightness: brightness,
      primary: tokens.accent,
      onPrimary: isDark ? const Color(0xFF041411) : Colors.white,
      secondary: tokens.accentSecondary,
      onSecondary: isDark ? const Color(0xFF04131D) : Colors.white,
      tertiary: tokens.proGold,
      error: tokens.danger,
      surface: tokens.surface,
      onSurface: tokens.textPrimary,
      onSurfaceVariant: tokens.textSecondary,
      outline: tokens.borderStrong,
      outlineVariant: tokens.border,
      surfaceContainerLow: tokens.surface,
      surfaceContainerHighest: tokens.surfaceElevated,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: tokens.canvas,
      colorScheme: colorScheme,
      dividerColor: tokens.border,
      appBarTheme: AppBarTheme(
        backgroundColor: tokens.canvas,
        foregroundColor: tokens.textPrimary,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: tokens.surface,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: tokens.border, width: 1),
        ),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return isDark ? const Color(0xFF041411) : Colors.white;
          }
          return tokens.textMuted;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return tokens.accent;
          }
          return tokens.surfaceElevated;
        }),
        trackOutlineColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return Colors.transparent;
          }
          return tokens.borderStrong;
        }),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: tokens.surface,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        indicatorColor: tokens.accent.withValues(alpha: isDark ? 0.16 : 0.12),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: tokens.accent, size: 22);
          }
          return IconThemeData(color: tokens.textMuted, size: 22);
        }),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return TextStyle(
              color: tokens.textPrimary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.1,
            );
          }
          return TextStyle(
            color: tokens.textMuted,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          );
        }),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: tokens.surface,
        surfaceTintColor: Colors.transparent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      extensions: [tokens],
    );
  }
}
