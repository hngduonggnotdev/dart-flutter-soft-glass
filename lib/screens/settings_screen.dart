import 'package:material_ui/material_ui.dart';

import '../models/glass_settings.dart';
import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import '../widgets/glass_button.dart';
import '../widgets/glass_surface.dart';
import '../widgets/glass_toggle.dart';

/// Live theme and surface material controls for tuning Soft Glass appearance.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.isWebLayout});

  final bool isWebLayout;

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
    final settings = GlassSettingsScope.of(context);
    final padding = isWebLayout
        ? GlassSpacing.pagePaddingDesktop
        : GlassSpacing.pagePaddingMobile;

    return SingleChildScrollView(
      padding: padding,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 820),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GlassSurface(
                borderRadius: GlassSpacing.borderRadiusXl,
                padding: const EdgeInsets.all(GlassSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Appearance',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dark Obsidian Glass',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              Text(
                                'Switch between airy Light Frost and deep translucent dark mode.',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        GlassSwitch(
                          value: settings.isDark,
                          onChanged: (_) => settings.toggleThemeMode(),
                          semanticLabel: 'Dark Obsidian Glass',
                        ),
                      ],
                    ),
                    const SizedBox(height: GlassSpacing.lg),
                    Text(
                      'Platform Shell Preview',
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(height: GlassSpacing.xs),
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
              ),
              const SizedBox(height: GlassSpacing.lg),
              GlassSurface(
                borderRadius: GlassSpacing.borderRadiusXl,
                padding: const EdgeInsets.all(GlassSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Glass Material Tuning',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Backdrop Blur',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        Text(
                          '${settings.blurSigma.round()} px',
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: colors.accent),
                        ),
                      ],
                    ),
                    Slider(
                      value: settings.blurSigma,
                      min: 4,
                      max: 36,
                      divisions: 16,
                      activeColor: colors.accent,
                      onChanged: settings.setBlurSigma,
                    ),
                    const SizedBox(height: GlassSpacing.sm),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Surface Opacity',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                        Text(
                          '${(settings.surfaceOpacity * 100).round()}%',
                          style: Theme.of(context).textTheme.labelMedium
                              ?.copyWith(color: colors.accent),
                        ),
                      ],
                    ),
                    Slider(
                      value: settings.surfaceOpacity,
                      min: 0.2,
                      max: 0.85,
                      divisions: 13,
                      activeColor: colors.accentSecondary,
                      onChanged: settings.setSurfaceOpacity,
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Ambient Color Orbs',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              Text(
                                'Render soft pastel/aurora orbs behind frosted layers.',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        GlassSwitch(
                          value: settings.showAmbientOrbs,
                          onChanged: settings.setShowAmbientOrbs,
                          semanticLabel: 'Ambient Color Orbs',
                        ),
                      ],
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Reduce Motion',
                                style: Theme.of(context).textTheme.titleSmall,
                              ),
                              Text(
                                'Disable page transition animations for accessibility.',
                                style: Theme.of(context).textTheme.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        GlassSwitch(
                          value: settings.reduceMotion,
                          onChanged: settings.setReduceMotion,
                          semanticLabel: 'Reduce Motion',
                        ),
                      ],
                    ),
                    const SizedBox(height: GlassSpacing.lg),
                    GlassButton(
                      label: 'Reset Material Defaults',
                      variant: GlassButtonVariant.secondary,
                      onPressed: settings.resetDefaults,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
