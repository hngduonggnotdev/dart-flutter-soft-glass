import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../models/glass_settings.dart';
import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';

/// Foundational frosted surface of the Soft Glass design system.
///
/// Combines a clipped [BackdropFilter] blur, diagonal translucent sheen,
/// luminous hairline border, and soft ambient shadow.
class GlassSurface extends StatelessWidget {
  const GlassSurface({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = GlassSpacing.borderRadiusLg,
    this.blurSigma,
    this.opacity,
    this.tintColor,
    this.borderColor,
    this.borderWidth = 1.1,
    this.enableShadow = true,
    this.width,
    this.height,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BorderRadius borderRadius;
  final double? blurSigma;
  final double? opacity;
  final Color? tintColor;
  final Color? borderColor;
  final double borderWidth;
  final bool enableShadow;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final settings = GlassSettingsScope.maybeOf(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final effectiveBlur = blurSigma ?? settings?.blurSigma ?? 20;
    final baseOpacity = opacity ?? settings?.surfaceOpacity ?? 0.56;
    final effectiveTint = tintColor ?? colors.surfaceTint;

    final topAlpha = (isDark ? baseOpacity * 0.72 : baseOpacity * 1.18).clamp(
      0.08,
      0.92,
    );
    final bottomAlpha = (isDark ? baseOpacity * 0.48 : baseOpacity * 0.78)
        .clamp(0.06, 0.85);

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: enableShadow
            ? [
                BoxShadow(
                  color: colors.shadowColor,
                  blurRadius: 28,
                  spreadRadius: -8,
                  offset: const Offset(0, 14),
                ),
                BoxShadow(
                  color: colors.shadowColor.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: effectiveBlur,
            sigmaY: effectiveBlur,
          ),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: borderRadius,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  effectiveTint.withValues(alpha: topAlpha),
                  effectiveTint.withValues(alpha: bottomAlpha),
                ],
              ),
              border: Border.all(
                color: borderColor ?? colors.borderHighlight,
                width: borderWidth,
              ),
            ),
            child: padding == null
                ? child
                : Padding(padding: padding!, child: child),
          ),
        ),
      ),
    );
  }
}
