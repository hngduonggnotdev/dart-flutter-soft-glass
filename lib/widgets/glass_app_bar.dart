import 'package:material_ui/material_ui.dart';

import '../icons/soft_glass_icons.dart';
import '../models/glass_settings.dart';
import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import 'glass_badge.dart';
import 'glass_surface.dart';

/// Floating frosted header bar adapting between Web and Native App layouts.
class GlassAppBar extends StatelessWidget {
  const GlassAppBar({
    super.key,
    required this.title,
    required this.subtitle,
    required this.isWebLayout,
  });

  final String title;
  final String subtitle;
  final bool isWebLayout;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final settings = GlassSettingsScope.of(context);

    return GlassSurface(
      borderRadius: GlassSpacing.borderRadiusXl,
      padding: EdgeInsets.symmetric(
        horizontal: isWebLayout ? GlassSpacing.lg : GlassSpacing.md,
        vertical: GlassSpacing.sm,
      ),
      child: Row(
        children: [
          if (!isWebLayout) ...[
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [colors.accent, colors.accentSecondary],
                ),
              ),
              alignment: Alignment.center,
              child: const WebFeatureIcon(
                type: WebFeatureIconType.responsiveGrid,
                size: 19,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: GlassSpacing.sm),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          if (isWebLayout) ...[
            GlassBadge(
              label: settings.isDark ? 'Dark Obsidian' : 'Light Frost',
              color: colors.accentSecondary,
            ),
            const SizedBox(width: GlassSpacing.sm),
          ],
          _GlassIconAction(
            tooltip: settings.isDark
                ? 'Switch to light glass'
                : 'Switch to dark glass',
            onPressed: settings.toggleThemeMode,
            icon: Icon(
              settings.isDark
                  ? Icons.light_mode_rounded
                  : Icons.dark_mode_rounded,
              size: 18,
              color: colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlassIconAction extends StatelessWidget {
  const _GlassIconAction({
    required this.tooltip,
    required this.onPressed,
    required this.icon,
  });

  final String tooltip;
  final VoidCallback onPressed;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;

    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: GlassSpacing.borderRadiusPill,
        onTap: onPressed,
        child: Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: colors.surfaceTint.withValues(alpha: 0.88),
            border: Border.all(color: colors.borderHighlight),
          ),
          alignment: Alignment.center,
          child: icon,
        ),
      ),
    );
  }
}
