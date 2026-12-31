import 'package:material_ui/material_ui.dart';

import 'models/glass_settings.dart';
import 'screens/home_shell.dart';
import 'theme/glass_theme.dart';

/// Root application widget managing theme mode and Soft Glass settings.
class SoftGlassApp extends StatefulWidget {
  const SoftGlassApp({super.key});

  @override
  State<SoftGlassApp> createState() => _SoftGlassAppState();
}

class _SoftGlassAppState extends State<SoftGlassApp> {
  final GlassSettings _settings = GlassSettings();

  @override
  void dispose() {
    _settings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GlassSettingsScope(
      settings: _settings,
      child: ListenableBuilder(
        listenable: _settings,
        builder: (context, _) {
          return MaterialApp(
            title: 'Soft Glass UI',
            debugShowCheckedModeBanner: false,
            theme: GlassTheme.light(),
            darkTheme: GlassTheme.dark(),
            themeMode: _settings.themeMode,
            home: const HomeShell(),
          );
        },
      ),
    );
  }
}
