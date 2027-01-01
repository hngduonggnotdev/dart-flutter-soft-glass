import 'package:material_ui/material_ui.dart';

/// Preview mode allowing developers to inspect both Web and Native layouts
/// regardless of the host runtime.
enum PlatformPreviewMode {
  auto('Auto'),
  web('Web'),
  nativeApp('Native');

  const PlatformPreviewMode(this.label);

  final String label;
}

/// Shared runtime configuration for the Soft Glass showcase app.
///
/// Uses Flutter's built-in [ChangeNotifier] so the kit stays zero-dependency
/// and works directly with [ListenableBuilder].
class GlassSettings extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  PlatformPreviewMode _previewMode = PlatformPreviewMode.auto;
  double _blurSigma = 24;
  double _surfaceOpacity = 0.90;
  bool _reduceMotion = false;
  bool _showAmbientOrbs = true;

  ThemeMode get themeMode => _themeMode;
  PlatformPreviewMode get previewMode => _previewMode;
  double get blurSigma => _blurSigma;
  double get surfaceOpacity => _surfaceOpacity;
  bool get reduceMotion => _reduceMotion;
  bool get showAmbientOrbs => _showAmbientOrbs;

  bool get isDark => _themeMode == ThemeMode.dark;

  void setThemeMode(ThemeMode mode) {
    if (_themeMode == mode) return;
    _themeMode = mode;
    notifyListeners();
  }

  void toggleThemeMode() {
    setThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }

  void setPreviewMode(PlatformPreviewMode mode) {
    if (_previewMode == mode) return;
    _previewMode = mode;
    notifyListeners();
  }

  void setBlurSigma(double value) {
    final clamped = value.clamp(4.0, 36.0);
    if (_blurSigma == clamped) return;
    _blurSigma = clamped;
    notifyListeners();
  }

  void setSurfaceOpacity(double value) {
    final clamped = value.clamp(0.5, 0.96);
    if (_surfaceOpacity == clamped) return;
    _surfaceOpacity = clamped;
    notifyListeners();
  }

  void setReduceMotion(bool value) {
    if (_reduceMotion == value) return;
    _reduceMotion = value;
    notifyListeners();
  }

  void setShowAmbientOrbs(bool value) {
    if (_showAmbientOrbs == value) return;
    _showAmbientOrbs = value;
    notifyListeners();
  }

  void resetDefaults() {
    _blurSigma = 24;
    _surfaceOpacity = 0.90;
    _reduceMotion = false;
    _showAmbientOrbs = true;
    _previewMode = PlatformPreviewMode.auto;
    notifyListeners();
  }
}

/// Provides [GlassSettings] down the widget tree without external packages.
class GlassSettingsScope extends InheritedNotifier<GlassSettings> {
  const GlassSettingsScope({
    super.key,
    required GlassSettings settings,
    required super.child,
  }) : super(notifier: settings);

  static GlassSettings of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<GlassSettingsScope>();
    assert(scope != null, 'No GlassSettingsScope found in widget tree.');
    return scope!.notifier!;
  }

  static GlassSettings? maybeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<GlassSettingsScope>()
        ?.notifier;
  }
}
