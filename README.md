# Soft Glass UI (`dart-flutter-soft-glass`)

Bộ giao diện **Soft Glass** (kính mờ mềm mại) thuần **Dart / Flutter** dành cho cả **Web** và **App Native (iOS / Android / Desktop)**, đi kèm bộ **16 icon vector tuỳ chỉnh** vẽ bằng `CustomPainter` mô tả các tính năng Web và App Native.

- **0 thư viện UI bên thứ 3** — chỉ sử dụng Flutter SDK, `BackdropFilter`, `LinearGradient`, `CustomPainter`, và `ChangeNotifier` / `ListenableBuilder`.
- **Adaptive Web & Native Shell** — tự động chuyển giữa `GlassSidebar` (Web/Desktop) và floating pill `GlassBottomNav` (Mobile/Native), có nút chuyển đổi chế độ xem thử (`Auto` / `Web` / `Native`) ngay trong giao diện.
- **Light Frost & Dark Obsidian** — hai bảng màu sáng/tối đi kèm thanh chỉnh độ mờ (`Backdrop Blur`), độ trong suốt (`Surface Opacity`), orb nền và giảm chuyển động (`Reduce Motion`).

## Cấu trúc thư mục

```text
dart-flutter-soft-glass/
├── lib/
│   ├── main.dart                     # Entry point
│   ├── app.dart                      # SoftGlassApp + Theme + GlassSettingsScope
│   ├── soft_glass_ui.dart            # Barrel export của toàn bộ UI kit
│   ├── core/
│   │   ├── platform_adapter.dart     # Nhận diện host & chuyển layout Web/Native
│   │   └── responsive.dart           # Breakpoints & số cột lưới adaptive
│   ├── models/
│   │   ├── feature_item.dart         # Metadata cho Web / Native feature icon
│   │   └── glass_settings.dart       # ChangeNotifier state & InheritedNotifier scope
│   ├── theme/
│   │   ├── glass_colors.dart         # ThemeExtension (Light Frost / Dark Obsidian)
│   │   ├── glass_spacing.dart        # Spacing, border radius & padding tokens
│   │   ├── glass_theme.dart          # ThemeData builders
│   │   └── glass_typography.dart     # Typographic scale
│   ├── icons/
│   │   ├── soft_glass_icons.dart     # Catalog 16 icon & factory buildById
│   │   ├── web_feature_icons.dart    # 8 CustomPainter icons cho Web
│   │   └── native_feature_icons.dart # 8 CustomPainter icons cho Native App
│   ├── widgets/
│   │   ├── glass_app_bar.dart        # Floating top bar
│   │   ├── glass_badge.dart          # Status / platform pill badge
│   │   ├── glass_bottom_nav.dart     # Floating pill bottom bar (Native)
│   │   ├── glass_button.dart         # Primary / Secondary / Ghost buttons
│   │   ├── glass_card.dart           # Card có hover lift (Web) & press scale (Native)
│   │   ├── glass_dialog.dart         # Modal dialog kính mờ
│   │   ├── glass_icon_badge.dart     # Squircle nền kính mờ cho icon
│   │   ├── glass_scaffold.dart       # Canvas nền có các ambient orbs
│   │   ├── glass_sidebar.dart        # Frosted sidebar navigation (Web)
│   │   ├── glass_surface.dart        # Container kính mờ nền tảng
│   │   ├── glass_text_field.dart     # Input field có focus glow
│   │   └── glass_toggle.dart         # GlassSwitch & GlassSegmentedControl
│   └── screens/
│       ├── home_shell.dart           # Shell điều hướng adaptive
│       ├── overview_screen.dart      # Trang tổng quan + preview switcher
│       ├── icons_screen.dart         # Thư viện icon lọc & tìm kiếm
│       ├── components_screen.dart    # Playground tương tác các widget
│       └── settings_screen.dart      # Tuỳ chỉnh theme & thông số kính mờ
├── test/
│   └── widget_test.dart              # Widget & unit tests
├── android/  ios/  web/  linux/  macos/  windows/
├── analysis_options.yaml
└── pubspec.yaml
```

## Bộ icon tuỳ chỉnh (16 icons)

### Web Feature Icons (`WebFeatureIcon`)
1. `browser` — Browser Shell
2. `responsiveGrid` — Responsive Grid
3. `cloudSync` — Cloud Sync
4. `seoGlobe` — Global Web (SEO & i18n)
5. `webhookApi` — Webhook API
6. `sslShield` — SSL Security
7. `extension` — Extensions
8. `codeEmbed` — Code Embed

### Native App Feature Icons (`NativeFeatureIcon`)
1. `biometrics` — Biometrics (Face ID / Touch ID)
2. `pushBell` — Push Alerts
3. `camera` — Native Camera
4. `offlineVault` — Offline Vault
5. `gpsCompass` — GPS Location
6. `haptics` — Haptics
7. `homeWidget` — Home Widgets
8. `nfcConnect` — NFC & BLE

## Chạy dự án

```bash
flutter pub get

# Chạy trên Web
flutter run -d chrome

# Build Web release
flutter build web

# Chạy trên Android / iOS / Desktop
flutter run

# Kiểm tra lint & test
flutter analyze
flutter test
```
