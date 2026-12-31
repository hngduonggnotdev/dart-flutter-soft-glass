import 'package:material_ui/material_ui.dart';

/// Platform target represented by a feature icon or showcase card.
enum FeaturePlatform {
  web('Web'),
  nativeApp('Native App');

  const FeaturePlatform(this.label);

  final String label;
}

/// Metadata describing a Web or Native feature icon in the catalog.
@immutable
class FeatureIconSpec {
  const FeatureIconSpec({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.description,
    required this.platform,
    required this.accentColor,
    required this.tags,
  });

  final String id;
  final String name;
  final String subtitle;
  final String description;
  final FeaturePlatform platform;
  final Color accentColor;
  final List<String> tags;
}
