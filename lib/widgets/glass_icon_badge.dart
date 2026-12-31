import 'package:material_ui/material_ui.dart';

import '../theme/glass_colors.dart';

/// Soft frosted squircle badge for framing custom Web and Native feature icons.
class GlassIconBadge extends StatelessWidget {
  const GlassIconBadge({
    super.key,
    required this.icon,
    required this.accentColor,
    this.size = 48,
    this.borderRadius = 15,
  });

  final Widget icon;
  final Color accentColor;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            accentColor.withValues(alpha: isDark ? 0.28 : 0.18),
            accentColor.withValues(alpha: isDark ? 0.12 : 0.08),
          ],
        ),
        border: Border.all(
          color: colors.borderHighlight.withValues(alpha: isDark ? 0.25 : 0.8),
        ),
        boxShadow: [
          BoxShadow(
            color: accentColor.withValues(alpha: isDark ? 0.24 : 0.18),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: icon,
    );
  }
}
