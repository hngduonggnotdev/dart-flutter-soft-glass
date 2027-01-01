import 'dart:ui';

import 'package:material_ui/material_ui.dart';

import '../models/glass_settings.dart';
import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';

/// Foundational liquid-glass surface of the Soft Glass design system.
///
/// Combines a clipped [BackdropFilter] blur with a slight saturation lift,
/// a diagonal translucent sheen, a curved specular "water drop" highlight
/// along the top edge, a luminous refractive rim (bright on top, softer
/// below), inner bottom glow for thickness, and a soft ambient shadow.
///
/// The specular/rim layers are static gradients painted once, so the cost
/// stays low on weak phones. True refraction that bends the backdrop is not
/// possible over platform views on Flutter Web; this approximates the
/// liquid look convincingly without per-frame shaders.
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
    this.liquidIntensity = 1.0,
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

  /// Strength of the liquid specular/rim layers. `1.0` is the default
  /// water-drop look, `0` disables it (plain frosted glass).
  final double liquidIntensity;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final settings = GlassSettingsScope.maybeOf(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final effectiveBlur = blurSigma ?? settings?.blurSigma ?? 24;
    final baseOpacity = opacity ?? settings?.surfaceOpacity ?? 0.90;
    final effectiveTint = tintColor ?? colors.surfaceTint;
    final liquid = liquidIntensity.clamp(0.0, 1.5);

    // Near-opaque frosted body, like the reference map UI: warm cream
    // glass at ~0.90 alpha (light) / navy charcoal at ~0.85 (dark) over
    // a strong blur, so text and icons stay crisp over a busy map or
    // satellite imagery. The water-drop character is only a thin sheen
    // on the top edge plus a 1px rim; the body itself never thins out.
    final topAlpha = (isDark ? baseOpacity - 0.03 : baseOpacity).clamp(
      0.05,
      0.94,
    );
    final bottomAlpha = (isDark ? baseOpacity - 0.06 : baseOpacity - 0.02)
        .clamp(0.04, 0.92);

    // Slight saturation + brightness lift so colours behind the glass stay
    // vivid, like light passing through water. Cheap static colour matrix
    // composed with the blur.
    const s = 1.02;
    const lumR = 0.2126, lumG = 0.7152, lumB = 0.0722;
    final saturation = ColorFilter.matrix(<double>[
      lumR + (1 - lumR) * s,
      lumG - lumG * s,
      lumB - lumB * s,
      0,
      2,
      lumR - lumR * s,
      lumG + (1 - lumG) * s,
      lumB - lumB * s,
      0,
      2,
      lumR - lumR * s,
      lumG - lumG * s,
      lumB + (1 - lumB) * s,
      0,
      2,
      0,
      0,
      0,
      1,
      0,
    ]);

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
        child: Stack(
          children: [
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.compose(
                  outer: saturation,
                  inner: ImageFilter.blur(
                    sigmaX: effectiveBlur,
                    sigmaY: effectiveBlur,
                  ),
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
                ),
              ),
            ),
            if (liquid > 0)
              Positioned.fill(
                child: IgnorePointer(
                  child: CustomPaint(
                    painter: _LiquidGlassPainter(
                      borderRadius: borderRadius,
                      intensity: liquid,
                      isDark: isDark,
                    ),
                  ),
                ),
              ),
            padding == null ? child : Padding(padding: padding!, child: child),
          ],
        ),
      ),
    );
  }
}

/// Paints the static liquid layers: curved top specular sheen, a soft
/// diagonal water streak, luminous rim and inner bottom glow.
class _LiquidGlassPainter extends CustomPainter {
  const _LiquidGlassPainter({
    required this.borderRadius,
    required this.intensity,
    required this.isDark,
  });

  final BorderRadius borderRadius;
  final double intensity;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final rect = Offset.zero & size;
    final rrect = borderRadius.resolve(TextDirection.ltr).toRRect(rect);
    canvas.save();
    canvas.clipRRect(rrect);

    final i = intensity;
    final sheenAlpha = (isDark ? 0.10 : 0.14) * i;

    // 1. Curved specular band hugging the top edge, fading downwards —
    //    the bright "water drop" highlight. The ellipse top edge makes
    //    the light pool curve like a droplet surface.
    final sheenRect = Rect.fromLTWH(
      -size.width * 0.15,
      -size.height * 0.62,
      size.width * 1.3,
      size.height * 0.92,
    );
    final sheenPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.35, -0.9),
        radius: 1.15,
        colors: [
          Colors.white.withValues(alpha: sheenAlpha.clamp(0.0, 0.85)),
          Colors.white.withValues(alpha: sheenAlpha * 0.35),
          Colors.white.withValues(alpha: 0),
        ],
        stops: const [0.0, 0.32, 1.0],
      ).createShader(sheenRect);
    canvas.drawOval(sheenRect, sheenPaint);

    // 2. Thin bright line right under the top rim, strongest top-left,
    //    like light catching the droplet's edge.
    final topLinePaint = Paint()
      ..shader = LinearGradient(
        colors: [
          Colors.white.withValues(alpha: (isDark ? 0.45 : 0.55) * i),
          Colors.white.withValues(alpha: (isDark ? 0.25 : 0.35) * i),
          Colors.white.withValues(alpha: 0.05 * i),
        ],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;
    final inset = rrect.deflate(0.9);
    canvas.drawArc(
      Rect.fromLTWH(inset.left, inset.top, inset.width, inset.height * 1.6),
      3.35, // just past pi: starts at left edge
      2.75, // sweeps across the top to the right edge
      false,
      topLinePaint,
    );

    // 3. Inner bottom glow: light pooling at the lower edge gives the
    //    surface thickness, paired with a whisper of inner shadow above it.
    final bottomGlow = Paint()
      ..shader = LinearGradient(
        begin: Alignment.bottomCenter,
        end: Alignment.center,
        colors: [
          Colors.white.withValues(alpha: (isDark ? 0.05 : 0.08) * i),
          Colors.white.withValues(alpha: 0),
        ],
      ).createShader(rect);
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.62, size.width, size.height * 0.38),
      bottomGlow,
    );

    // 4. Refractive rim: full outline gradient, bright top fading to a
    //    slightly darker, cooler bottom edge.
    final rimPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Colors.white.withValues(alpha: (isDark ? 0.40 : 0.50) * i),
          Colors.white.withValues(alpha: (isDark ? 0.15 : 0.22) * i),
          (isDark ? Colors.black : const Color(0xFF5A6B8A)).withValues(
            alpha: (isDark ? 0.25 : 0.10) * i,
          ),
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;
    canvas.drawRRect(rrect.deflate(0.65), rimPaint);

    // 5. Side specular streaks: vertical light columns hugging the left
    //    and right edges, like light bending around a droplet's sides.
    for (final isLeft in [true, false]) {
      final sideRect = Rect.fromLTWH(
        isLeft ? 0 : size.width * 0.90,
        size.height * 0.08,
        size.width * 0.10,
        size.height * 0.84,
      );
      final sidePaint = Paint()
        ..shader = LinearGradient(
          begin: isLeft ? Alignment.centerLeft : Alignment.centerRight,
          end: isLeft ? Alignment.centerRight : Alignment.centerLeft,
          colors: [
            Colors.white.withValues(
              alpha: ((isLeft ? 0.06 : 0.04) * (isDark ? 0.7 : 1.0) * i).clamp(
                0.0,
                0.8,
              ),
            ),
            Colors.white.withValues(alpha: 0),
          ],
        ).createShader(sideRect);
      canvas.drawRect(sideRect, sidePaint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_LiquidGlassPainter oldDelegate) =>
      oldDelegate.borderRadius != borderRadius ||
      oldDelegate.intensity != intensity ||
      oldDelegate.isDark != isDark;
}
