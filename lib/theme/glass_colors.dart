import 'package:material_ui/material_ui.dart';

/// Semantic color tokens for the Soft Glass design system.
///
/// Provides paired palettes for both [Brightness.light] (airy frosted milk)
/// and [Brightness.dark] (translucent obsidian glass) surfaces.
@immutable
class GlassColors extends ThemeExtension<GlassColors> {
  const GlassColors({
    required this.canvasBase,
    required this.orbPrimary,
    required this.orbSecondary,
    required this.orbTertiary,
    required this.surfaceTint,
    required this.surfaceTintStrong,
    required this.borderHighlight,
    required this.borderSubtle,
    required this.shadowColor,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.accent,
    required this.accentSecondary,
    required this.success,
    required this.warning,
    required this.danger,
  });

  final Color canvasBase;
  final Color orbPrimary;
  final Color orbSecondary;
  final Color orbTertiary;
  final Color surfaceTint;
  final Color surfaceTintStrong;
  final Color borderHighlight;
  final Color borderSubtle;
  final Color shadowColor;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color accent;
  final Color accentSecondary;
  final Color success;
  final Color warning;
  final Color danger;

  /// Soft frosted light palette over pastel sky, lavender, and mint orbs.
  static const GlassColors light = GlassColors(
    canvasBase: Color(0xFFEEF2FA),
    orbPrimary: Color(0xFFA7C7FF),
    orbSecondary: Color(0xFFD5B8FF),
    orbTertiary: Color(0xFFA8F0DF),
    surfaceTint: Color(0xFFFFF6E9),
    surfaceTintStrong: Color(0xFFFFFBF3),
    borderHighlight: Color(0xE6FFFFFF),
    borderSubtle: Color(0x52FFFFFF),
    shadowColor: Color(0x1F324678),
    textPrimary: Color(0xFF141B2D),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF7B879B),
    accent: Color(0xFF3B6EF6),
    accentSecondary: Color(0xFF7C5CFF),
    success: Color(0xFF16A37A),
    warning: Color(0xFFE08C1B),
    danger: Color(0xFFE14B61),
  );

  /// Deep obsidian glass palette over muted indigo, cyan, and plum orbs.
  static const GlassColors dark = GlassColors(
    canvasBase: Color(0xFF0A0F1E),
    orbPrimary: Color(0xFF284794),
    orbSecondary: Color(0xFF4E2A82),
    orbTertiary: Color(0xFF115E6B),
    surfaceTint: Color(0xFF141C2E),
    surfaceTintStrong: Color(0xFF1B2538),
    borderHighlight: Color(0x38FFFFFF),
    borderSubtle: Color(0x18FFFFFF),
    shadowColor: Color(0x5902050E),
    textPrimary: Color(0xFFF1F5FF),
    textSecondary: Color(0xFFB5C2DC),
    textMuted: Color(0xFF7685A3),
    accent: Color(0xFF6B9BFF),
    accentSecondary: Color(0xFFA68BFF),
    success: Color(0xFF34D399),
    warning: Color(0xFFF5B041),
    danger: Color(0xFFF87185),
  );

  @override
  GlassColors copyWith({
    Color? canvasBase,
    Color? orbPrimary,
    Color? orbSecondary,
    Color? orbTertiary,
    Color? surfaceTint,
    Color? surfaceTintStrong,
    Color? borderHighlight,
    Color? borderSubtle,
    Color? shadowColor,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? accent,
    Color? accentSecondary,
    Color? success,
    Color? warning,
    Color? danger,
  }) {
    return GlassColors(
      canvasBase: canvasBase ?? this.canvasBase,
      orbPrimary: orbPrimary ?? this.orbPrimary,
      orbSecondary: orbSecondary ?? this.orbSecondary,
      orbTertiary: orbTertiary ?? this.orbTertiary,
      surfaceTint: surfaceTint ?? this.surfaceTint,
      surfaceTintStrong: surfaceTintStrong ?? this.surfaceTintStrong,
      borderHighlight: borderHighlight ?? this.borderHighlight,
      borderSubtle: borderSubtle ?? this.borderSubtle,
      shadowColor: shadowColor ?? this.shadowColor,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      accent: accent ?? this.accent,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
    );
  }

  @override
  GlassColors lerp(ThemeExtension<GlassColors>? other, double t) {
    if (other is! GlassColors) return this;
    return GlassColors(
      canvasBase: Color.lerp(canvasBase, other.canvasBase, t)!,
      orbPrimary: Color.lerp(orbPrimary, other.orbPrimary, t)!,
      orbSecondary: Color.lerp(orbSecondary, other.orbSecondary, t)!,
      orbTertiary: Color.lerp(orbTertiary, other.orbTertiary, t)!,
      surfaceTint: Color.lerp(surfaceTint, other.surfaceTint, t)!,
      surfaceTintStrong: Color.lerp(
        surfaceTintStrong,
        other.surfaceTintStrong,
        t,
      )!,
      borderHighlight: Color.lerp(borderHighlight, other.borderHighlight, t)!,
      borderSubtle: Color.lerp(borderSubtle, other.borderSubtle, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}

/// Convenience getter for reading [GlassColors] from the active [Theme].
extension GlassColorsContext on BuildContext {
  GlassColors get glassColors =>
      Theme.of(this).extension<GlassColors>() ?? GlassColors.light;
}
