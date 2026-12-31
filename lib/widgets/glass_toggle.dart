import 'package:material_ui/material_ui.dart';

import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import 'glass_surface.dart';

/// Smooth soft-glass toggle switch with glowing thumb transition.
class GlassSwitch extends StatelessWidget {
  const GlassSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.semanticLabel,
  });

  final bool value;
  final ValueChanged<bool> onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;

    return Semantics(
      toggled: value,
      label: semanticLabel,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: () => onChanged(!value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            width: 52,
            height: 30,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              borderRadius: GlassSpacing.borderRadiusPill,
              gradient: value
                  ? LinearGradient(
                      colors: [colors.accent, colors.accentSecondary],
                    )
                  : null,
              color: value ? null : colors.surfaceTint.withValues(alpha: 0.4),
              border: Border.all(
                color: value
                    ? Colors.white.withValues(alpha: 0.35)
                    : colors.borderHighlight,
              ),
              boxShadow: value
                  ? [
                      BoxShadow(
                        color: colors.accent.withValues(alpha: 0.28),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : null,
            ),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOutBack,
              alignment: value ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.14),
                      blurRadius: 6,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Option descriptor for [GlassSegmentedControl].
class GlassSegment<T> {
  const GlassSegment({required this.value, required this.label, this.icon});

  final T value;
  final String label;
  final Widget? icon;
}

/// Frosted pill segmented control used for platform preview and category filters.
class GlassSegmentedControl<T> extends StatelessWidget {
  const GlassSegmentedControl({
    super.key,
    required this.segments,
    required this.selected,
    required this.onSelected,
  });

  final List<GlassSegment<T>> segments;
  final T selected;
  final ValueChanged<T> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;

    return GlassSurface(
      borderRadius: GlassSpacing.borderRadiusPill,
      padding: const EdgeInsets.all(4),
      enableShadow: false,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final segment in segments)
            _SegmentButton<T>(
              segment: segment,
              isSelected: segment.value == selected,
              accentColor: colors.accent,
              textColor: colors.textPrimary,
              mutedColor: colors.textSecondary,
              onTap: () => onSelected(segment.value),
            ),
        ],
      ),
    );
  }
}

class _SegmentButton<T> extends StatelessWidget {
  const _SegmentButton({
    required this.segment,
    required this.isSelected,
    required this.accentColor,
    required this.textColor,
    required this.mutedColor,
    required this.onTap,
  });

  final GlassSegment<T> segment;
  final bool isSelected;
  final Color accentColor;
  final Color textColor;
  final Color mutedColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: GlassSpacing.borderRadiusPill,
            color: isSelected
                ? accentColor.withValues(alpha: 0.16)
                : Colors.transparent,
            border: Border.all(
              color: isSelected
                  ? accentColor.withValues(alpha: 0.34)
                  : Colors.transparent,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (segment.icon != null) ...[
                segment.icon!,
                const SizedBox(width: 6),
              ],
              Text(
                segment.label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: isSelected ? accentColor : mutedColor,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
