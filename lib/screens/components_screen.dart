import 'package:material_ui/material_ui.dart';

import '../icons/soft_glass_icons.dart';
import '../theme/glass_colors.dart';
import '../theme/glass_spacing.dart';
import '../widgets/glass_badge.dart';
import '../widgets/glass_button.dart';
import '../widgets/glass_card.dart';
import '../widgets/glass_dialog.dart';
import '../widgets/glass_icon_badge.dart';
import '../widgets/glass_surface.dart';
import '../widgets/glass_text_field.dart';
import '../widgets/glass_toggle.dart';

/// Interactive catalog showcasing Soft Glass UI controls and form elements.
class ComponentsScreen extends StatefulWidget {
  const ComponentsScreen({super.key, required this.isWebLayout});

  final bool isWebLayout;

  @override
  State<ComponentsScreen> createState() => _ComponentsScreenState();
}

class _ComponentsScreenState extends State<ComponentsScreen> {
  bool _notificationsEnabled = true;
  bool _biometricLock = true;
  bool _cloudBackup = false;
  int _density = 1;

  void _openPreviewDialog() {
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
                  icon: NativeFeatureIcon(
                    type: NativeFeatureIconType.pushBell,
                    color: dialogContext.glassColors.accent,
                    size: 24,
                  ),
                  accentColor: dialogContext.glassColors.accent,
                ),
                const SizedBox(width: GlassSpacing.sm),
                Expanded(
                  child: Text(
                    'Soft Glass Modal',
                    style: Theme.of(dialogContext).textTheme.titleLarge,
                  ),
                ),
              ],
            ),
            const SizedBox(height: GlassSpacing.md),
            Text(
              'Frosted dialogs inherit the active light or dark palette and animate smoothly across both Web and Native runtimes.',
              style: Theme.of(dialogContext).textTheme.bodyLarge,
            ),
            const SizedBox(height: GlassSpacing.lg),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GlassButton(
                  label: 'Cancel',
                  variant: GlassButtonVariant.ghost,
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
                const SizedBox(width: 8),
                GlassButton(
                  label: 'Confirm',
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.glassColors;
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
              // Buttons
              GlassSurface(
                borderRadius: GlassSpacing.borderRadiusXl,
                padding: const EdgeInsets.all(GlassSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Buttons & Actions',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Hover glow for desktop browsers, tactile scale press for mobile touch.',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        GlassButton(
                          label: 'Primary Action',
                          icon: const WebFeatureIcon(
                            type: WebFeatureIconType.cloudSync,
                            size: 18,
                            color: Colors.white,
                          ),
                          onPressed: _openPreviewDialog,
                        ),
                        GlassButton(
                          label: 'Secondary Glass',
                          variant: GlassButtonVariant.secondary,
                          icon: NativeFeatureIcon(
                            type: NativeFeatureIconType.camera,
                            size: 18,
                            color: colors.textPrimary,
                          ),
                          onPressed: _openPreviewDialog,
                        ),
                        GlassButton(
                          label: 'Ghost',
                          variant: GlassButtonVariant.ghost,
                          onPressed: _openPreviewDialog,
                        ),
                        const GlassButton(
                          label: 'Disabled',
                          variant: GlassButtonVariant.secondary,
                          onPressed: null,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: GlassSpacing.lg),

              // Inputs & badges
              GlassSurface(
                borderRadius: GlassSpacing.borderRadiusXl,
                padding: const EdgeInsets.all(GlassSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Inputs & Status Badges',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    GlassTextField(
                      labelText: 'Workspace Domain',
                      hintText: 'soft-glass.example.dev',
                      prefixIcon: WebFeatureIcon(
                        type: WebFeatureIconType.seoGlobe,
                        size: 18,
                        color: colors.accent,
                      ),
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    GlassTextField(
                      labelText: 'API Secret',
                      hintText: '••••••••••••',
                      obscureText: true,
                      prefixIcon: NativeFeatureIcon(
                        type: NativeFeatureIconType.offlineVault,
                        size: 18,
                        color: colors.accentSecondary,
                      ),
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        GlassBadge(label: 'Online', color: colors.success),
                        GlassBadge(label: 'Syncing', color: colors.accent),
                        GlassBadge(label: 'Pending', color: colors.warning),
                        GlassBadge(label: 'Error', color: colors.danger),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: GlassSpacing.lg),

              // Switches & segmented control
              GlassSurface(
                borderRadius: GlassSpacing.borderRadiusXl,
                padding: const EdgeInsets.all(GlassSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Toggles & Segmented Control',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: GlassSpacing.md),
                    _ToggleRow(
                      title: 'Push Notifications',
                      subtitle: 'Native APNs & FCM alerts with badge dot',
                      value: _notificationsEnabled,
                      onChanged: (v) =>
                          setState(() => _notificationsEnabled = v),
                      icon: NativeFeatureIcon(
                        type: NativeFeatureIconType.pushBell,
                        color: colors.accentSecondary,
                        size: 20,
                      ),
                      accentColor: colors.accentSecondary,
                    ),
                    const SizedBox(height: GlassSpacing.sm),
                    _ToggleRow(
                      title: 'Biometric Unlock',
                      subtitle: 'Require Face ID or fingerprint on resume',
                      value: _biometricLock,
                      onChanged: (v) => setState(() => _biometricLock = v),
                      icon: NativeFeatureIcon(
                        type: NativeFeatureIconType.biometrics,
                        color: colors.accent,
                        size: 20,
                      ),
                      accentColor: colors.accent,
                    ),
                    const SizedBox(height: GlassSpacing.sm),
                    _ToggleRow(
                      title: 'Background Cloud Sync',
                      subtitle: 'Sync preferences between Web and Mobile',
                      value: _cloudBackup,
                      onChanged: (v) => setState(() => _cloudBackup = v),
                      icon: WebFeatureIcon(
                        type: WebFeatureIconType.cloudSync,
                        color: colors.success,
                        size: 20,
                      ),
                      accentColor: colors.success,
                    ),
                    const SizedBox(height: GlassSpacing.lg),
                    Wrap(
                      spacing: 12,
                      runSpacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Text(
                          'Layout Density:',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                        GlassSegmentedControl<int>(
                          selected: _density,
                          onSelected: (v) => setState(() => _density = v),
                          segments: const [
                            GlassSegment(value: 0, label: 'Compact'),
                            GlassSegment(value: 1, label: 'Regular'),
                            GlassSegment(value: 2, label: 'Airy'),
                          ],
                        ),
                      ],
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

class _ToggleRow extends StatelessWidget {
  const _ToggleRow({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
    required this.icon,
    required this.accentColor,
  });

  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      padding: const EdgeInsets.all(GlassSpacing.sm),
      borderRadius: GlassSpacing.borderRadiusMd,
      child: Row(
        children: [
          GlassIconBadge(
            icon: icon,
            accentColor: accentColor,
            size: 40,
            borderRadius: 12,
          ),
          const SizedBox(width: GlassSpacing.sm),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: GlassSpacing.sm),
          GlassSwitch(value: value, onChanged: onChanged, semanticLabel: title),
        ],
      ),
    );
  }
}
