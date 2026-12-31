import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

import '../models/glass_settings.dart';
import 'responsive.dart';

/// Resolves whether the app should present the Web shell or Native App shell
/// given the host platform, screen width, and user preview override.
abstract final class PlatformAdapter {
  static bool get isRunningOnWeb => kIsWeb;

  static String get hostPlatformLabel {
    if (kIsWeb) return 'Web';
    return switch (defaultTargetPlatform) {
      TargetPlatform.iOS => 'iOS',
      TargetPlatform.android => 'Android',
      TargetPlatform.macOS => 'macOS',
      TargetPlatform.windows => 'Windows',
      TargetPlatform.linux => 'Linux',
      TargetPlatform.fuchsia => 'Fuchsia',
    };
  }

  static bool shouldUseWebLayout(
    BuildContext context,
    PlatformPreviewMode previewMode,
  ) {
    return switch (previewMode) {
      PlatformPreviewMode.web => true,
      PlatformPreviewMode.nativeApp => false,
      PlatformPreviewMode.auto => !Responsive.isMobile(context),
    };
  }
}
