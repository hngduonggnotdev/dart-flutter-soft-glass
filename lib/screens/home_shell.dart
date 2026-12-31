import 'package:material_ui/material_ui.dart';

import '../core/platform_adapter.dart';
import '../icons/soft_glass_icons.dart';
import '../models/glass_settings.dart';
import '../theme/glass_spacing.dart';
import '../widgets/glass_app_bar.dart';
import '../widgets/glass_bottom_nav.dart';
import '../widgets/glass_scaffold.dart';
import '../widgets/glass_sidebar.dart';
import 'components_screen.dart';
import 'icons_screen.dart';
import 'overview_screen.dart';
import 'settings_screen.dart';

/// Adaptive application shell switching between a Web frosted sidebar layout
/// and a Native App floating pill bottom navigation bar.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;

  static final List<GlassNavItem> _navItems = [
    GlassNavItem(
      label: 'Overview',
      iconBuilder: (color, size) => WebFeatureIcon(
        type: WebFeatureIconType.responsiveGrid,
        color: color,
        size: size,
      ),
    ),
    GlassNavItem(
      label: 'Icons',
      iconBuilder: (color, size) => NativeFeatureIcon(
        type: NativeFeatureIconType.homeWidget,
        color: color,
        size: size,
      ),
    ),
    GlassNavItem(
      label: 'Widgets',
      iconBuilder: (color, size) => WebFeatureIcon(
        type: WebFeatureIconType.extension,
        color: color,
        size: size,
      ),
    ),
    GlassNavItem(
      label: 'Theme',
      iconBuilder: (color, size) => NativeFeatureIcon(
        type: NativeFeatureIconType.haptics,
        color: color,
        size: size,
      ),
    ),
  ];

  static const List<String> _titles = [
    'Soft Glass UI',
    'Feature Icon Catalog',
    'Glass Components',
    'Surface & Theme',
  ];

  void _handleSelect(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final settings = GlassSettingsScope.of(context);
    final isWebLayout = PlatformAdapter.shouldUseWebLayout(
      context,
      settings.previewMode,
    );

    final subtitle =
        '${isWebLayout ? "Web shell" : "Native shell"} • Host: ${PlatformAdapter.hostPlatformLabel}';

    final page = switch (_selectedIndex) {
      0 => OverviewScreen(
        isWebLayout: isWebLayout,
        onOpenIcons: () => _handleSelect(1),
        onOpenComponents: () => _handleSelect(2),
      ),
      1 => IconsScreen(isWebLayout: isWebLayout),
      2 => ComponentsScreen(isWebLayout: isWebLayout),
      _ => SettingsScreen(isWebLayout: isWebLayout),
    };

    final bodyContent = Column(
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
            isWebLayout ? GlassSpacing.xl : GlassSpacing.md,
            isWebLayout ? GlassSpacing.lg : GlassSpacing.sm,
            isWebLayout ? GlassSpacing.xl : GlassSpacing.md,
            GlassSpacing.sm,
          ),
          child: GlassAppBar(
            title: _titles[_selectedIndex],
            subtitle: subtitle,
            isWebLayout: isWebLayout,
          ),
        ),
        Expanded(
          child: AnimatedSwitcher(
            duration: settings.reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 220),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: KeyedSubtree(key: ValueKey(_selectedIndex), child: page),
          ),
        ),
      ],
    );

    return GlassScaffold(
      child: isWebLayout
          ? Row(
              children: [
                GlassSidebar(
                  items: _navItems,
                  selectedIndex: _selectedIndex,
                  onSelected: _handleSelect,
                ),
                Expanded(child: bodyContent),
              ],
            )
          : SafeArea(
              bottom: false,
              child: Stack(
                children: [
                  bodyContent,
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: GlassBottomNav(
                      items: _navItems,
                      selectedIndex: _selectedIndex,
                      onSelected: _handleSelect,
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}
