import 'package:material_ui/material_ui.dart';

import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import 'glass_sidebar.dart';
import 'glass_spring.dart';
import 'glass_surface.dart';

/// Native-style floating pill bottom navigation bar with frosted glass depth.
class GlassBottomNav extends StatelessWidget {
  const GlassBottomNav({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<GlassNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          GlassSpacing.md,
          0,
          GlassSpacing.md,
          GlassSpacing.sm,
        ),
        child: GlassSurface(
          borderRadius: GlassSpacing.borderRadiusPill,
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7),
          opacity: 0.7,
          blurSigma: 24,
          child: Row(
            children: [
              for (var i = 0; i < items.length; i++)
                Expanded(
                  child: _BottomNavButton(
                    item: items[i],
                    isSelected: i == selectedIndex,
                    accentColor: colors.accent,
                    mutedColor: colors.textMuted,
                    onTap: () => onSelected(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomNavButton extends StatelessWidget {
  const _BottomNavButton({
    required this.item,
    required this.isSelected,
    required this.accentColor,
    required this.mutedColor,
    required this.onTap,
  });

  final GlassNavItem item;
  final bool isSelected;
  final Color accentColor;
  final Color mutedColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? accentColor : mutedColor;

    return Semantics(
      selected: isSelected,
      button: true,
      label: item.label,
      child: InkWell(
        borderRadius: GlassSpacing.borderRadiusPill,
        onTap: onTap,
        child: GlassSpringPress(
          pressedScale: 0.90,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            padding: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              borderRadius: GlassSpacing.borderRadiusPill,
              color: isSelected
                  ? accentColor.withValues(alpha: 0.14)
                  : Colors.transparent,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                item.iconBuilder(color, 20),
                const SizedBox(height: 3),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
