import 'package:material_ui/material_ui.dart';

/// Shared spacing, radius, and blur constants for Soft Glass surfaces.
abstract final class GlassSpacing {
  static const double xxs = 4;
  static const double xs = 8;
  static const double sm = 12;
  static const double md = 16;
  static const double lg = 20;
  static const double xl = 24;
  static const double xxl = 32;
  static const double xxxl = 48;

  static const double radiusSm = 12;
  static const double radiusMd = 18;
  static const double radiusLg = 24;
  static const double radiusXl = 30;
  static const double radiusPill = 999;

  static const BorderRadius borderRadiusSm = BorderRadius.all(
    Radius.circular(radiusSm),
  );
  static const BorderRadius borderRadiusMd = BorderRadius.all(
    Radius.circular(radiusMd),
  );
  static const BorderRadius borderRadiusLg = BorderRadius.all(
    Radius.circular(radiusLg),
  );
  static const BorderRadius borderRadiusXl = BorderRadius.all(
    Radius.circular(radiusXl),
  );
  static const BorderRadius borderRadiusPill = BorderRadius.all(
    Radius.circular(radiusPill),
  );

  static const EdgeInsets pagePaddingMobile = EdgeInsets.fromLTRB(
    md,
    sm,
    md,
    108,
  );
  static const EdgeInsets pagePaddingDesktop = EdgeInsets.fromLTRB(
    xxl,
    lg,
    xxl,
    xxl,
  );
}
