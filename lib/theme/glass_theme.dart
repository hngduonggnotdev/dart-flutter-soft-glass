import 'package:material_ui/material_ui.dart';

import 'glass_colors.dart';
import 'glass_spacing.dart';
import 'glass_typography.dart';

/// Builds [ThemeData] configured with the Soft Glass design language.
abstract final class GlassTheme {
  static ThemeData light() => _build(Brightness.light, GlassColors.light);

  static ThemeData dark() => _build(Brightness.dark, GlassColors.dark);

  static ThemeData _build(Brightness brightness, GlassColors colors) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: colors.accent,
      brightness: brightness,
      primary: colors.accent,
      secondary: colors.accentSecondary,
      surface: colors.canvasBase,
      error: colors.danger,
    );

    final textTheme = GlassTypography.buildTextTheme(colors);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colors.canvasBase,
      textTheme: textTheme,
      splashFactory: InkRipple.splashFactory,
      dividerTheme: DividerThemeData(
        color: colors.borderSubtle,
        thickness: 1,
        space: 1,
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: colors.textPrimary.withValues(alpha: 0.88),
          borderRadius: GlassSpacing.borderRadiusSm,
        ),
        textStyle: textTheme.bodySmall?.copyWith(color: colors.canvasBase),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: colors.surfaceTintStrong.withValues(alpha: 0.95),
        selectedColor: const Color(0xFF6F7D4F),
        labelStyle: textTheme.labelLarge?.copyWith(
          color: colors.textPrimary,
        ),
        secondaryLabelStyle: textTheme.labelLarge?.copyWith(
          color: Colors.white,
        ),
        side: BorderSide(color: colors.borderHighlight, width: 1),
        showCheckmark: false,
      ),
      extensions: <ThemeExtension<dynamic>>[colors],
    );
  }
}
