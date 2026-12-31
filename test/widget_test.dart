import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:soft_glass_ui/app.dart';
import 'package:soft_glass_ui/soft_glass_ui.dart';

void main() {
  group('SoftGlassIcons catalog', () {
    test('contains 8 Web icons and 8 Native App icons', () {
      final webCount = SoftGlassIcons.catalog
          .where((item) => item.platform == FeaturePlatform.web)
          .length;
      final nativeCount = SoftGlassIcons.catalog
          .where((item) => item.platform == FeaturePlatform.nativeApp)
          .length;

      expect(SoftGlassIcons.catalog.length, 16);
      expect(webCount, 8);
      expect(nativeCount, 8);
    });
  });

  group('SoftGlassApp', () {
    testWidgets('renders overview and switches between Web and Native shells', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 860);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const SoftGlassApp());
      await tester.pumpAndSettle();

      // Web sidebar is visible on wide desktop viewports.
      expect(find.byType(GlassSidebar), findsOneWidget);
      expect(find.byType(GlassBottomNav), findsNothing);
      expect(find.text('Soft Glass UI for\nWeb & Native Apps'), findsOneWidget);

      // Switching preview shell to Native swaps in the floating pill bottom nav.
      await tester.tap(find.text('Native'));
      await tester.pumpAndSettle();

      expect(find.byType(GlassBottomNav), findsOneWidget);
      expect(find.byType(GlassSidebar), findsNothing);
    });

    testWidgets('navigates to Icons catalog and filters Native icons', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 860);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const SoftGlassApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Explore Icons'));
      await tester.pumpAndSettle();

      expect(find.text('Feature Icon Catalog'), findsOneWidget);
      expect(find.text('Browser Shell'), findsOneWidget);
      expect(find.text('Biometrics'), findsOneWidget);

      await tester.tap(find.text('Native (8)'));
      await tester.pumpAndSettle();

      expect(find.text('Biometrics'), findsOneWidget);
      expect(find.text('Browser Shell'), findsNothing);
    });

    testWidgets('toggles between Light Frost and Dark Obsidian theme', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(1280, 860);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const SoftGlassApp());
      await tester.pumpAndSettle();

      expect(find.text('Light Frost'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.dark_mode_rounded));
      await tester.pumpAndSettle();

      expect(find.text('Dark Obsidian'), findsOneWidget);
    });
  });
}
