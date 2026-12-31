import 'package:material_ui/material_ui.dart';

/// Layout breakpoints shared across Web and Native App shells.
abstract final class Responsive {
  static const double mobileBreakpoint = 680;
  static const double desktopBreakpoint = 1080;

  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < mobileBreakpoint;

  static bool isTablet(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= mobileBreakpoint && width < desktopBreakpoint;
  }

  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= desktopBreakpoint;

  /// Returns the recommended grid column count for the current viewport width.
  static int gridColumns(BuildContext context, {int maxColumns = 4}) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 1200) return maxColumns;
    if (width >= 860) return maxColumns > 3 ? 3 : maxColumns;
    if (width >= 520) return 2;
    return 1;
  }
}
