import 'package:material_ui/material_ui.dart';

import '../core/responsive.dart';
import '../icons/soft_glass_icons.dart';
import '../models/feature_item.dart';
import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import '../widgets/glass_badge.dart';
import '../widgets/glass_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/glass_dialog.dart';
import '../widgets/glass_icon_badge.dart';
import '../widgets/glass_text_field.dart';
import '../widgets/glass_toggle.dart';

enum _IconFilter { all, web, nativeApp }

/// Filterable gallery displaying all custom Web and Native App feature icons.
class IconsScreen extends StatefulWidget {
  const IconsScreen({super.key, required this.isWebLayout});

  final bool isWebLayout;

  @override
  State<IconsScreen> createState() => _IconsScreenState();
}

class _IconsScreenState extends State<IconsScreen> {
  _IconFilter _filter = _IconFilter.all;
  String _query = '';

  List<FeatureIconSpec> get _filteredIcons {
    final normalized = _query.trim().toLowerCase();
    return SoftGlassIcons.catalog.where((item) {
      final matchesFilter = switch (_filter) {
        _IconFilter.all => true,
        _IconFilter.web => item.platform == FeaturePlatform.web,
        _IconFilter.nativeApp => item.platform == FeaturePlatform.nativeApp,
      };
      if (!matchesFilter) return false;
      if (normalized.isEmpty) return true;
      return item.name.toLowerCase().contains(normalized) ||
          item.subtitle.toLowerCase().contains(normalized) ||
          item.tags.any((tag) => tag.contains(normalized));
    }).toList();
  }

  void _showIconDetail(FeatureIconSpec item) {
    showGlassDialog<void>(
      context: context,
      builder: (dialogContext) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GlassIconBadge(
                  icon: SoftGlassIcons.buildById(
                    item.id,
                    size: 32,
                    color: item.accentColor,
                  ),
                  accentColor: item.accentColor,
                  size: 62,
                  borderRadius: 18,
                ),
                const SizedBox(width: GlassSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: Theme.of(dialogContext).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 4),
                      GlassBadge(
                        label: item.platform.label,
                        color: item.accentColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: GlassSpacing.md),
            Text(
              item.description,
              style: Theme.of(dialogContext).textTheme.bodyLarge,
            ),
            const SizedBox(height: GlassSpacing.md),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final tag in item.tags)
                  GlassBadge(
                    label: '#$tag',
                    color: dialogContext.glassColors.textSecondary,
                  ),
              ],
            ),
            const SizedBox(height: GlassSpacing.lg),
            Align(
              alignment: Alignment.centerRight,
              child: GlassButton(
                label: 'Close',
                variant: GlassButtonVariant.secondary,
                onPressed: () => Navigator.of(dialogContext).pop(),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final items = _filteredIcons;
    final columns = Responsive.gridColumns(
      context,
      maxColumns: widget.isWebLayout ? 4 : 2,
    );
    final padding = widget.isWebLayout
        ? GlassSpacing.pagePaddingDesktop
        : GlassSpacing.pagePaddingMobile;

    return SingleChildScrollView(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Wrap(
                spacing: GlassSpacing.md,
                runSpacing: GlassSpacing.sm,
                crossAxisAlignment: WrapCrossAlignment.center,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: widget.isWebLayout ? 340 : double.infinity,
                    child: GlassTextField(
                      hintText: 'Search web or native icons...',
                      prefixIcon: Icon(
                        Icons.search_rounded,
                        size: 20,
                        color: colors.textMuted,
                      ),
                      onChanged: (value) => setState(() => _query = value),
                    ),
                  ),
                  GlassSegmentedControl<_IconFilter>(
                    selected: _filter,
                    onSelected: (value) => setState(() => _filter = value),
                    segments: const [
                      GlassSegment(value: _IconFilter.all, label: 'All (16)'),
                      GlassSegment(value: _IconFilter.web, label: 'Web (8)'),
                      GlassSegment(
                        value: _IconFilter.nativeApp,
                        label: 'Native (8)',
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: GlassSpacing.lg),
              if (items.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 48),
                    child: Text(
                      'No icons match "$_query".',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                  ),
                )
              else
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    crossAxisSpacing: GlassSpacing.md,
                    mainAxisSpacing: GlassSpacing.md,
                    mainAxisExtent: 172,
                  ),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    return GlassCard(
                      onTap: () => _showIconDetail(item),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              GlassIconBadge(
                                icon: SoftGlassIcons.buildById(
                                  item.id,
                                  size: 24,
                                  color: item.accentColor,
                                ),
                                accentColor: item.accentColor,
                                size: 48,
                                borderRadius: 15,
                              ),
                              GlassBadge(
                                label: item.platform == FeaturePlatform.web
                                    ? 'WEB'
                                    : 'NATIVE',
                                color: item.accentColor,
                              ),
                            ],
                          ),
                          const Spacer(),
                          Text(
                            item.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            item.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
