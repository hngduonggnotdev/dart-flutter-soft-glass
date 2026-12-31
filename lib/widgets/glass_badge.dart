import 'package:material_ui/material_ui.dart';

import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';

/// Compact translucent pill label for platform tags and status indicators.
class GlassBadge extends StatelessWidget {
  const GlassBadge({super.key, required this.label, this.color, this.leading});

  final String label;
  final Color? color;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final accent = color ?? colors.accent;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: accent.withValues(alpha: 0.14),
        borderRadius: GlassSpacing.borderRadiusPill,
        border: Border.all(color: accent.withValues(alpha: 0.26)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 5)],
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall
                ?.copyWith(color: accent, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
