import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// Damped-spring curve: fast approach, one gentle overshoot, settle.
///
/// This is the analytic step response of an under-damped spring
/// (damping ratio 0.55), normalised so t=0 → 0 and t=1 → 1. The
/// overshoot is ~12% of the travelled distance: a button released
/// from scale 0.94 peaks near 1.008, lively like Liquid Glass
/// without turning cartoonish. Static math per frame, no physics
/// simulation cost, so it stays light on weak phones.
class GlassSpringCurve extends Curve {
  const GlassSpringCurve();

  static const double _zeta = 0.55; // damping ratio
  static const double _omega = 14.0; // natural frequency over t in [0,1]

  @override
  double transformInternal(double t) {
    if (t <= 0) return 0;
    if (t >= 1) return 1;
    final wd = _omega * math.sqrt(1 - _zeta * _zeta);
    final decay = math.exp(-_zeta * _omega * t);
    final phase = wd * t;
    final value =
        1 -
        decay *
            (math.cos(phase) +
                (_zeta / math.sqrt(1 - _zeta * _zeta)) * math.sin(phase));
    // Normalise the tail so the curve lands exactly on 1.
    final endDecay = math.exp(-_zeta * _omega);
    final endValue =
        1 -
        endDecay *
            (math.cos(wd) +
                (_zeta / math.sqrt(1 - _zeta * _zeta)) * math.sin(wd));
    return value / endValue;
  }
}

/// Shared spring timing for press/release micro-animations.
abstract final class GlassSpring {
  static const Curve curve = GlassSpringCurve();

  /// Press-down: quick and direct, no bounce on the way in.
  static const Duration pressDuration = Duration(milliseconds: 90);
  static const Curve pressCurve = Curves.easeOut;

  /// Release: spring back with a slight overshoot.
  static const Duration releaseDuration = Duration(milliseconds: 460);

  /// Panels/dialogs springing in.
  static const Duration entranceDuration = Duration(milliseconds: 420);

  /// True when the platform asks for reduced motion.
  static bool reducedMotion(BuildContext context) =>
      MediaQuery.disableAnimationsOf(context);
}

/// Scale wrapper with springy press/release, honouring reduced motion.
///
/// Pressing shrinks quickly to [pressedScale]; releasing springs back
/// to 1.0 with one soft overshoot. With reduced motion it snaps.
class GlassSpringPress extends StatefulWidget {
  const GlassSpringPress({
    super.key,
    required this.child,
    this.pressedScale = 0.94,
  });

  final Widget child;
  final double pressedScale;

  @override
  State<GlassSpringPress> createState() => _GlassSpringPressState();
}

class _GlassSpringPressState extends State<GlassSpringPress> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduced = GlassSpring.reducedMotion(context);
    return Listener(
      onPointerDown: (_) => setState(() => _pressed = true),
      onPointerUp: (_) => setState(() => _pressed = false),
      onPointerCancel: (_) => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? widget.pressedScale : 1.0,
        duration: reduced
            ? Duration.zero
            : (_pressed
                  ? GlassSpring.pressDuration
                  : GlassSpring.releaseDuration),
        curve: _pressed ? GlassSpring.pressCurve : GlassSpring.curve,
        child: widget.child,
      ),
    );
  }
}
