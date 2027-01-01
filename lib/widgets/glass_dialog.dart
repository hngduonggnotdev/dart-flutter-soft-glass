import 'package:material_ui/material_ui.dart';

import '../theme/glass_spacing.dart';
import 'glass_spring.dart';
import 'glass_surface.dart';

/// Opens a centered frosted modal dialog with a soft zoom-fade transition.
Future<T?> showGlassDialog<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool barrierDismissible = true,
  double maxWidth = 460,
}) {
  return showGeneralDialog<T>(
    context: context,
    barrierDismissible: barrierDismissible,
    barrierLabel: MaterialLocalizations.of(context).modalBarrierDismissLabel,
    barrierColor: Colors.black.withValues(alpha: 0.24),
    transitionDuration: GlassSpring.entranceDuration,
    pageBuilder: (dialogContext, _, _) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(GlassSpacing.xl),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Material(
              type: MaterialType.transparency,
              child: GlassSurface(
                borderRadius: GlassSpacing.borderRadiusXl,
                padding: const EdgeInsets.all(GlassSpacing.xl),
                opacity: 0.72,
                blurSigma: 26,
                child: builder(dialogContext),
              ),
            ),
          ),
        ),
      );
    },
    transitionBuilder: (_, animation, _, child) {
      final fade = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOut,
        reverseCurve: Curves.easeIn,
      );
      final spring = CurvedAnimation(
        parent: animation,
        curve: GlassSpring.curve,
        reverseCurve: Curves.easeInCubic,
      );
      return FadeTransition(
        opacity: fade,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.92, end: 1.0).animate(spring),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(spring),
            child: child,
          ),
        ),
      );
    },
  );
}
