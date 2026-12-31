import 'package:material_ui/material_ui.dart';

import '../models/feature_item.dart';
import 'native_feature_icons.dart';
import 'web_feature_icons.dart';

export 'native_feature_icons.dart';
export 'web_feature_icons.dart';

/// Unified catalog and renderer for all Web and Native App feature icons.
abstract final class SoftGlassIcons {
  static const List<FeatureIconSpec> catalog = [
    // Web feature icons
    FeatureIconSpec(
      id: 'web.browser',
      name: 'Browser Shell',
      subtitle: 'SPA & Multi-tab UI',
      description: 'Frosted desktop browser frame with window chrome, address pill, and fluid content slot.',
      platform: FeaturePlatform.web,
      accentColor: Color(0xFF3B6EF6),
      tags: ['web', 'browser', 'tab', 'window'],
    ),
    FeatureIconSpec(
      id: 'web.responsive_grid',
      name: 'Responsive Grid',
      subtitle: 'Fluid Breakpoints',
      description: 'Adaptive column system that smoothly transitions between desktop web and mobile viewports.',
      platform: FeaturePlatform.web,
      accentColor: Color(0xFF4F46E5),
      tags: ['web', 'layout', 'grid', 'responsive'],
    ),
    FeatureIconSpec(
      id: 'web.cloud_sync',
      name: 'Cloud Sync',
      subtitle: 'Real-time State',
      description: 'Bidirectional cloud sync glyph for web dashboards, collaborative editors, and PWA caches.',
      platform: FeaturePlatform.web,
      accentColor: Color(0xFF0EA5E9),
      tags: ['web', 'cloud', 'sync', 'pwa'],
    ),
    FeatureIconSpec(
      id: 'web.seo_globe',
      name: 'Global Web',
      subtitle: 'SEO & i18n Routing',
      description: 'Internationalized globe icon suited for domain management, CDNs, and multi-region web apps.',
      platform: FeaturePlatform.web,
      accentColor: Color(0xFF14B8A6),
      tags: ['web', 'globe', 'seo', 'domain', 'cdn'],
    ),
    FeatureIconSpec(
      id: 'web.webhook_api',
      name: 'Webhook API',
      subtitle: 'Event Endpoints',
      description: 'Connected graph nodes representing REST, GraphQL, and real-time webhook integrations.',
      platform: FeaturePlatform.web,
      accentColor: Color(0xFF6366F1),
      tags: ['web', 'api', 'webhook', 'graph'],
    ),
    FeatureIconSpec(
      id: 'web.ssl_shield',
      name: 'SSL Security',
      subtitle: 'TLS & CSP Guard',
      description: 'Verified shield icon for HTTPS status indicators, CORS policies, and auth middleware.',
      platform: FeaturePlatform.web,
      accentColor: Color(0xFF16A37A),
      tags: ['web', 'security', 'ssl', 'https', 'shield'],
    ),
    FeatureIconSpec(
      id: 'web.extension',
      name: 'Extensions',
      subtitle: 'Modular Plugins',
      description: 'Puzzle block representing browser extensions, widget embeds, and composable web modules.',
      platform: FeaturePlatform.web,
      accentColor: Color(0xFF8B5CF6),
      tags: ['web', 'plugin', 'extension', 'module'],
    ),
    FeatureIconSpec(
      id: 'web.code_embed',
      name: 'Code Embed',
      subtitle: 'SDK & Snippets',
      description: 'Clean code card glyph for copyable snippets, developer portals, and interactive docs.',
      platform: FeaturePlatform.web,
      accentColor: Color(0xFF2563EB),
      tags: ['web', 'code', 'sdk', 'embed', 'docs'],
    ),

    // Native App feature icons
    FeatureIconSpec(
      id: 'native.biometrics',
      name: 'Biometrics',
      subtitle: 'Face & Touch Auth',
      description: 'Native biometric frame for Face ID, fingerprint unlock, and secure hardware key prompts.',
      platform: FeaturePlatform.nativeApp,
      accentColor: Color(0xFF7C5CFF),
      tags: ['native', 'faceid', 'touchid', 'auth', 'security'],
    ),
    FeatureIconSpec(
      id: 'native.push_bell',
      name: 'Push Alerts',
      subtitle: 'Local & Remote',
      description: 'Notification bell with active indicator dot for FCM, APNs, and scheduled local reminders.',
      platform: FeaturePlatform.nativeApp,
      accentColor: Color(0xFFEC4899),
      tags: ['native', 'notification', 'push', 'alert'],
    ),
    FeatureIconSpec(
      id: 'native.camera',
      name: 'Native Camera',
      subtitle: 'Capture & Scan',
      description: 'Rounded viewfinder icon for QR scanning, photo capture, and AR camera overlays.',
      platform: FeaturePlatform.nativeApp,
      accentColor: Color(0xFFF59E0B),
      tags: ['native', 'camera', 'photo', 'scan'],
    ),
    FeatureIconSpec(
      id: 'native.offline_vault',
      name: 'Offline Vault',
      subtitle: 'SQLite & Keychain',
      description: 'Local storage stack denoting offline-first caching, encrypted preferences, and sync queues.',
      platform: FeaturePlatform.nativeApp,
      accentColor: Color(0xFF06B6D4),
      tags: ['native', 'offline', 'database', 'storage'],
    ),
    FeatureIconSpec(
      id: 'native.gps_compass',
      name: 'GPS Location',
      subtitle: 'Geofence & Maps',
      description: 'Soft location pin for foreground tracking, nearby discovery, and native map SDKs.',
      platform: FeaturePlatform.nativeApp,
      accentColor: Color(0xFFE14B61),
      tags: ['native', 'gps', 'location', 'map'],
    ),
    FeatureIconSpec(
      id: 'native.haptics',
      name: 'Haptics',
      subtitle: 'Tactile Feedback',
      description: 'Device vibration silhouette representing subtle native impact feedback and gesture cues.',
      platform: FeaturePlatform.nativeApp,
      accentColor: Color(0xFF9333EA),
      tags: ['native', 'haptic', 'vibrate', 'gesture'],
    ),
    FeatureIconSpec(
      id: 'native.home_widget',
      name: 'Home Widgets',
      subtitle: 'iOS & Android Tiles',
      description: 'Modular tile layout symbolizing glanceable lock-screen and home-screen app widgets.',
      platform: FeaturePlatform.nativeApp,
      accentColor: Color(0xFF10B981),
      tags: ['native', 'widget', 'homescreen', 'glance'],
    ),
    FeatureIconSpec(
      id: 'native.nfc_connect',
      name: 'NFC & BLE',
      subtitle: 'Proximity Pairing',
      description: 'Radial wireless waves for tap-to-pair accessories, Bluetooth LE, and contactless NFC.',
      platform: FeaturePlatform.nativeApp,
      accentColor: Color(0xFF0284C7),
      tags: ['native', 'nfc', 'bluetooth', 'wireless'],
    ),
  ];

  static Widget buildById(
    String id, {
    double size = 24,
    Color? color,
    double strokeWidth = 1.75,
  }) {
    return switch (id) {
      'web.browser' => WebFeatureIcon(
        type: WebFeatureIconType.browser,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'web.responsive_grid' => WebFeatureIcon(
        type: WebFeatureIconType.responsiveGrid,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'web.cloud_sync' => WebFeatureIcon(
        type: WebFeatureIconType.cloudSync,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'web.seo_globe' => WebFeatureIcon(
        type: WebFeatureIconType.seoGlobe,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'web.webhook_api' => WebFeatureIcon(
        type: WebFeatureIconType.webhookApi,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'web.ssl_shield' => WebFeatureIcon(
        type: WebFeatureIconType.sslShield,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'web.extension' => WebFeatureIcon(
        type: WebFeatureIconType.extension,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'web.code_embed' => WebFeatureIcon(
        type: WebFeatureIconType.codeEmbed,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'native.biometrics' => NativeFeatureIcon(
        type: NativeFeatureIconType.biometrics,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'native.push_bell' => NativeFeatureIcon(
        type: NativeFeatureIconType.pushBell,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'native.camera' => NativeFeatureIcon(
        type: NativeFeatureIconType.camera,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'native.offline_vault' => NativeFeatureIcon(
        type: NativeFeatureIconType.offlineVault,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'native.gps_compass' => NativeFeatureIcon(
        type: NativeFeatureIconType.gpsCompass,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'native.haptics' => NativeFeatureIcon(
        type: NativeFeatureIconType.haptics,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'native.home_widget' => NativeFeatureIcon(
        type: NativeFeatureIconType.homeWidget,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      'native.nfc_connect' => NativeFeatureIcon(
        type: NativeFeatureIconType.nfcConnect,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
      _ => WebFeatureIcon(
        type: WebFeatureIconType.browser,
        size: size,
        color: color,
        strokeWidth: strokeWidth,
      ),
    };
  }
}
