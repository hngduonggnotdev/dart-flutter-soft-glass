import 'package:material_ui/material_ui.dart';

import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import 'glass_spring.dart';
import 'glass_surface.dart';

enum GlassButtonVariant { primary, secondary, ghost }

/// Tactile soft-glass button supporting Web hover states and Native press scale.
class GlassButton extends StatefulWidget {
  const GlassButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = GlassButtonVariant.primary,
    this.expand = false,
    this.padding = const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
  });

  final String label;
  final VoidCallback? onPressed;
  final Widget? icon;
  final GlassButtonVariant variant;
  final bool expand;
  final EdgeInsetsGeometry padding;

  @override
  State<GlassButton> createState() => _GlassButtonState();
}

class _GlassButtonState extends State<GlassButton> {
  bool _hovered = false;
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final enabled = widget.onPressed != null;

    final Widget content = Row(
      mainAxisSize: widget.expand ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (widget.icon != null) ...[widget.icon!, const SizedBox(width: 8)],
        Flexible(
          child: Text(
            widget.label,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: widget.variant == GlassButtonVariant.primary
                  ? Colors.white
                  : colors.textPrimary,
            ),
          ),
        ),
      ],
    );

    final Widget body = switch (widget.variant) {
      GlassButtonVariant.primary => AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        decoration: BoxDecoration(
          borderRadius: GlassSpacing.borderRadiusPill,
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              colors.accent.withValues(alpha: _hovered ? 1 : 0.94),
              colors.accentSecondary.withValues(alpha: _hovered ? 1 : 0.9),
            ],
          ),
          border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
          boxShadow: [
            BoxShadow(
              color: colors.accent.withValues(alpha: _hovered ? 0.38 : 0.28),
              blurRadius: _hovered ? 22 : 16,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: GlassSpacing.borderRadiusPill,
          child: Stack(
            children: [
              Padding(padding: widget.padding, child: content),
              // Liquid water-drop sheen: bright curved highlight pooling
              // along the top edge of the pill.
              Positioned.fill(
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withValues(alpha: 0.28),
                          Colors.white.withValues(alpha: 0.10),
                          Colors.white.withValues(alpha: 0),
                          Colors.white.withValues(alpha: 0.14),
                        ],
                        stops: const [0.0, 0.38, 0.72, 1.0],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      GlassButtonVariant.secondary => GlassSurface(
        padding: widget.padding,
        borderRadius: GlassSpacing.borderRadiusPill,
        opacity: _hovered ? 0.72 : 0.56,
        enableShadow: _hovered,
        child: content,
      ),
      GlassButtonVariant.ghost => AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: widget.padding,
        decoration: BoxDecoration(
          borderRadius: GlassSpacing.borderRadiusPill,
          color: _hovered
              ? colors.surfaceTint.withValues(alpha: 0.32)
              : Colors.transparent,
        ),
        child: content,
      ),
    };

    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: Opacity(
        opacity: enabled ? 1 : 0.5,
        child: MouseRegion(
          cursor: enabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
          onEnter: (_) => setState(() => _hovered = true),
          onExit: (_) => setState(() => _hovered = false),
          child: GestureDetector(
            onTapDown: enabled ? (_) => setState(() => _pressed = true) : null,
            onTapUp: enabled ? (_) => setState(() => _pressed = false) : null,
            onTapCancel: enabled
                ? () => setState(() => _pressed = false)
                : null,
            onTap: widget.onPressed,
            child: AnimatedScale(
              duration: GlassSpring.reducedMotion(context)
                  ? Duration.zero
                  : (_pressed
                        ? GlassSpring.pressDuration
                        : GlassSpring.releaseDuration),
              curve: _pressed ? GlassSpring.pressCurve : GlassSpring.curve,
              scale: _pressed ? 0.94 : 1.0,
              child: widget.expand
                  ? SizedBox(width: double.infinity, child: body)
                  : body,
            ),
          ),
        ),
      ),
    );
  }
}
