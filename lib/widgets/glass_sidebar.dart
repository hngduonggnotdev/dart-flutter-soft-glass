import 'package:material_ui/material_ui.dart';

import '../icons/soft_glass_icons.dart';
import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import 'glass_badge.dart';
import 'glass_surface.dart';

/// Navigation item shared between [GlassSidebar] and [GlassBottomNav].
class GlassNavItem {
  const GlassNavItem({required this.label, required this.iconBuilder});

  final String label;
  final Widget Function(Color color, double size) iconBuilder;
}

/// Web and Desktop floating frosted sidebar navigation rail.
class GlassSidebar extends StatelessWidget {
  const GlassSidebar({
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

    return GlassSurface(
      width: 248,
      margin: const EdgeInsets.fromLTRB(
        GlassSpacing.lg,
        GlassSpacing.lg,
        0,
        GlassSpacing.lg,
      ),
      borderRadius: GlassSpacing.borderRadiusXl,
      padding: const EdgeInsets.all(GlassSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [colors.accent, colors.accentSecondary],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: colors.accent.withValues(alpha: 0.32),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const WebFeatureIcon(
                  type: WebFeatureIconType.responsiveGrid,
                  size: 20,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: GlassSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Soft Glass',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    Text(
                      'Web & Native Kit',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: GlassSpacing.xl),
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 8),
            child: Text(
              'WORKSPACE',
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ),
          for (var i = 0; i < items.length; i++) ...[
            _SidebarTile(
              item: items[i],
              isSelected: i == selectedIndex,
              onTap: () => onSelected(i),
            ),
            const SizedBox(height: 6),
          ],
          const Spacer(),
          GlassSurface(
            borderRadius: GlassSpacing.borderRadiusMd,
            padding: const EdgeInsets.all(GlassSpacing.md),
            enableShadow: false,
            opacity: 0.88,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlassBadge(label: 'Pure Flutter', color: colors.success),
                const SizedBox(height: GlassSpacing.xs),
                Text(
                  'Zero external UI libraries. Built with CustomPainter & BackdropFilter.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarTile extends StatefulWidget {
  const _SidebarTile({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  final GlassNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_SidebarTile> createState() => _SidebarTileState();
}

class _SidebarTileState extends State<_SidebarTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final foreground = widget.isSelected ? colors.accent : colors.textSecondary;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: GlassSpacing.borderRadiusMd,
            color: widget.isSelected
                ? colors.accent.withValues(alpha: 0.14)
                : (_hovered
                      ? colors.surfaceTint.withValues(alpha: 0.55)
                      : Colors.transparent),
            border: Border.all(
              color: widget.isSelected
                  ? colors.accent.withValues(alpha: 0.3)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              widget.item.iconBuilder(foreground, 20),
              const SizedBox(width: GlassSpacing.sm),
              Expanded(
                child: Text(
                  widget.item.label,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: widget.isSelected
                        ? colors.accent
                        : colors.textPrimary,
                    fontWeight: widget.isSelected
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
              ),
              if (widget.isSelected)
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: colors.accent,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
