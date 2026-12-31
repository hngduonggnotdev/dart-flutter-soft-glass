import 'package:material_ui/material_ui.dart';

import '../models/glass_settings.dart';
import '../theme/glass_colors.dart';

/// Ambient background canvas rendering soft blurred color orbs behind glass
/// surfaces so translucency has natural depth on both Web and Native devices.
class GlassScaffold extends StatelessWidget {
  const GlassScaffold({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final settings = GlassSettingsScope.maybeOf(context);
    final showOrbs = settings?.showAmbientOrbs ?? true;

    return Scaffold(
      backgroundColor: colors.canvasBase,
      body: Stack(
        fit: StackFit.expand,
        children: [
          DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  colors.canvasBase,
                  Color.lerp(colors.canvasBase, colors.orbPrimary, 0.14)!,
                  Color.lerp(colors.canvasBase, colors.orbSecondary, 0.12)!,
                ],
              ),
            ),
          ),
          if (showOrbs) ...[
            Positioned(
              top: -120,
              left: -80,
              child: _AmbientOrb(
                size: 420,
                color: colors.orbPrimary.withValues(alpha: 0.45),
              ),
            ),
            Positioned(
              top: 140,
              right: -110,
              child: _AmbientOrb(
                size: 380,
                color: colors.orbSecondary.withValues(alpha: 0.4),
              ),
            ),
            Positioned(
              bottom: -140,
              left: 120,
              child: _AmbientOrb(
                size: 440,
                color: colors.orbTertiary.withValues(alpha: 0.36),
              ),
            ),
          ],
          child,
        ],
      ),
    );
  }
}

class _AmbientOrb extends StatelessWidget {
  const _AmbientOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color, color.withValues(alpha: 0)],
            stops: const [0, 0.72],
          ),
        ),
      ),
    );
  }
}
