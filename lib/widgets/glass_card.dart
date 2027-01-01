import 'package:material_ui/material_ui.dart';

import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import 'glass_spring.dart';
import 'glass_surface.dart';

/// Interactive frosted card with gentle hover elevation for Web/Desktop
/// and tactile press feedback for Native touch interactions.
class GlassCard extends StatefulWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(GlassSpacing.lg),
    this.borderRadius = GlassSpacing.borderRadiusLg,
    this.accentBorderColor,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final Color? accentBorderColor;

  @override
  State<GlassCard> createState() => _GlassCardState();
}

class _GlassCardState extends State<GlassCard> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final interactive = widget.onTap != null;

    final card = GlassSurface(
      padding: widget.padding,
      borderRadius: widget.borderRadius,
      borderColor: _hovered && interactive
          ? (widget.accentBorderColor ?? colors.accent.withValues(alpha: 0.45))
          : widget.accentBorderColor,
      child: widget.child,
    );

    if (!interactive) return card;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _pressed = true),
        onTapUp: (_) => setState(() => _pressed = false),
        onTapCancel: () => setState(() => _pressed = false),
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(
            0,
            _pressed ? 0 : (_hovered ? -2.5 : 0),
            0,
          ),
          child: AnimatedScale(
            duration: GlassSpring.reducedMotion(context)
                ? Duration.zero
                : (_pressed
                      ? GlassSpring.pressDuration
                      : GlassSpring.releaseDuration),
            curve: _pressed ? GlassSpring.pressCurve : GlassSpring.curve,
            scale: _pressed ? 0.97 : 1.0,
            child: card,
          ),
        ),
      ),
    );
  }
}
