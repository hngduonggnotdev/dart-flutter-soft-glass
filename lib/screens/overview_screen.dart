import 'package:material_ui/material_ui.dart';

import '../core/responsive.dart';
import '../icons/soft_glass_icons.dart';
import '../models/feature_item.dart';
import '../models/glass_settings.dart';
import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import '../widgets/glass_badge.dart';
import '../widgets/glass_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/glass_icon_badge.dart';
import '../widgets/glass_surface.dart';
import '../widgets/glass_toggle.dart';

/// Landing showcase presenting the Soft Glass system across Web and Native App.
class OverviewScreen extends StatelessWidget {
  const OverviewScreen({
    super.key,
    required this.isWebLayout,
    required this.onOpenIcons,
    required this.onOpenComponents,
  });

  final bool isWebLayout;
  final VoidCallback onOpenIcons;
  final VoidCallback onOpenComponents;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final settings = GlassSettingsScope.of(context);
    final padding = isWebLayout
        ? GlassSpacing.pagePaddingDesktop
        : GlassSpacing.pagePaddingMobile;

    final webItems = SoftGlassIcons.catalog
        .where((item) => item.platform == FeaturePlatform.web)
        .take(4)
        .toList();
    final nativeItems = SoftGlassIcons.catalog
        .where((item) => item.platform == FeaturePlatform.nativeApp)
        .take(4)
        .toList();

    return SingleChildScrollView(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Hero banner
              GlassSurface(
                borderRadius: GlassSpacing.borderRadiusXl,
                padding: EdgeInsets.all(
                  isWebLayout ? GlassSpacing.xxl : GlassSpacing.lg,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        GlassBadge(
                          label: 'Pure Dart & Flutter',
                          color: colors.accent,
                          leading: Icon(
                            Icons.auto_awesome_rounded,
                            size: 13,
                            color: colors.accent,
                          ),
                        ),
                        GlassBadge(
                          label: '16 Custom Icons',
                          color: colors.accentSecondary,
                        ),
                      ],
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    Text(
                      'Soft Glass UI for\nWeb & Native Apps',
                      style: isWebLayout
                          ? Theme.of(context).textTheme.displaySmall
                          : Theme.of(context).textTheme.headlineMedium,
                    ),
                    const SizedBox(height: GlassSpacing.sm),
                    ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 640),
                      child: Text(
                        'A lightweight, idiomatic Flutter design kit crafted with layered translucency, crisp hairline highlights, and custom vector icons tailored for both browser and native mobile features.',
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                    const SizedBox(height: GlassSpacing.lg),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        GlassButton(
                          label: 'Explore Icons',
                          icon: const WebFeatureIcon(
                            type: WebFeatureIconType.seoGlobe,
                            size: 18,
                            color: Colors.white,
                          ),
                          onPressed: onOpenIcons,
                        ),
                        GlassButton(
                          label: 'View Components',
                          variant: GlassButtonVariant.secondary,
                          icon: WebFeatureIcon(
                            type: WebFeatureIconType.extension,
                            size: 18,
                            color: colors.textPrimary,
                          ),
                          onPressed: onOpenComponents,
                        ),
                      ],
                    ),
                    const SizedBox(height: GlassSpacing.lg),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Preview Shell:',
                          style: Theme.of(context).textTheme.labelMedium,
                        ),
                        GlassSegmentedControl<PlatformPreviewMode>(
                          selected: settings.previewMode,
                          onSelected: settings.setPreviewMode,
                          segments: const [
                            GlassSegment(
                              value: PlatformPreviewMode.auto,
                              label: 'Auto',
                            ),
                            GlassSegment(
                              value: PlatformPreviewMode.web,
                              label: 'Web',
                            ),
                            GlassSegment(
                              value: PlatformPreviewMode.nativeApp,
                              label: 'Native',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: GlassSpacing.xl),

              // Quick metrics row
              _StatsRow(isWebLayout: isWebLayout),
              const SizedBox(height: GlassSpacing.xl),

              // Dual platform feature highlight grids
              if (Responsive.isDesktop(context) && isWebLayout)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _PlatformFeatureSection(
                        title: 'Web Features',
                        subtitle:
                            'Browser chrome, responsive layout & cloud sync',
                        badgeLabel: 'WEB',
                        badgeColor: colors.accent,
                        items: webItems,
                        onSeeAll: onOpenIcons,
                      ),
                    ),
                    const SizedBox(width: GlassSpacing.lg),
                    Expanded(
                      child: _PlatformFeatureSection(
                        title: 'Native App Features',
                        subtitle: 'Biometrics, push alerts, camera & haptics',
                        badgeLabel: 'NATIVE',
                        badgeColor: colors.accentSecondary,
                        items: nativeItems,
                        onSeeAll: onOpenIcons,
                      ),
                    ),
                  ],
                )
              else ...[
                _PlatformFeatureSection(
                  title: 'Web Features',
                  subtitle: 'Browser chrome, responsive layout & cloud sync',
                  badgeLabel: 'WEB',
                  badgeColor: colors.accent,
                  items: webItems,
                  onSeeAll: onOpenIcons,
                ),
                const SizedBox(height: GlassSpacing.lg),
                _PlatformFeatureSection(
                  title: 'Native App Features',
                  subtitle: 'Biometrics, push alerts, camera & haptics',
                  badgeLabel: 'NATIVE',
                  badgeColor: colors.accentSecondary,
                  items: nativeItems,
                  onSeeAll: onOpenIcons,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow({required this.isWebLayout});

  final bool isWebLayout;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final items = [
      (
        label: 'Web Icons',
        value: '8',
        hint: 'Vector CustomPainter',
        color: colors.accent,
        icon: WebFeatureIcon(
          type: WebFeatureIconType.browser,
          size: 20,
          color: colors.accent,
        ),
      ),
      (
        label: 'Native Icons',
        value: '8',
        hint: 'iOS & Android parity',
        color: colors.accentSecondary,
        icon: NativeFeatureIcon(
          type: NativeFeatureIconType.biometrics,
          size: 20,
          color: colors.accentSecondary,
        ),
      ),
      (
        label: 'Dependencies',
        value: '0',
        hint: 'Pure Flutter UI kit',
        color: colors.success,
        icon: WebFeatureIcon(
          type: WebFeatureIconType.sslShield,
          size: 20,
          color: colors.success,
        ),
      ),
    ];

    if (isWebLayout) {
      return Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(width: GlassSpacing.md),
            Expanded(child: _StatCard(item: items[i])),
          ],
        ],
      );
    }

    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: GlassSpacing.sm),
          _StatCard(item: items[i]),
        ],
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.item});

  final ({String label, String value, String hint, Color color, Widget icon})
  item;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(GlassSpacing.md),
      child: Row(
        children: [
          GlassIconBadge(
            icon: item.icon,
            accentColor: item.color,
            size: 44,
            borderRadius: 14,
          ),
          const SizedBox(width: GlassSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.value,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(height: 1.05),
                ),
                const SizedBox(height: 2),
                Text(item.label, style: Theme.of(context).textTheme.titleSmall),
                Text(item.hint, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PlatformFeatureSection extends StatelessWidget {
  const _PlatformFeatureSection({
    required this.title,
    required this.subtitle,
    required this.badgeLabel,
    required this.badgeColor,
    required this.items,
    required this.onSeeAll,
  });

  final String title;
  final String subtitle;
  final String badgeLabel;
  final Color badgeColor;
  final List<FeatureIconSpec> items;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      borderRadius: GlassSpacing.borderRadiusXl,
      padding: const EdgeInsets.all(GlassSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        GlassBadge(label: badgeLabel, color: badgeColor),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              GlassButton(
                label: 'All',
                variant: GlassButtonVariant.ghost,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                onPressed: onSeeAll,
              ),
            ],
          ),
          const SizedBox(height: GlassSpacing.md),
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: GlassSpacing.sm),
            GlassCard(
              padding: const EdgeInsets.all(GlassSpacing.sm),
              borderRadius: GlassSpacing.borderRadiusMd,
              onTap: onSeeAll,
              child: Row(
                children: [
                  GlassIconBadge(
                    icon: SoftGlassIcons.buildById(
                      items[i].id,
                      size: 22,
                      color: items[i].accentColor,
                    ),
                    accentColor: items[i].accentColor,
                    size: 42,
                    borderRadius: 13,
                  ),
                  const SizedBox(width: GlassSpacing.sm),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          items[i].name,
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        Text(
                          items[i].subtitle,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: context.glassColors.textMuted,
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
