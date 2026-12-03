import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'features/splash/splash_screen.dart';

void main() => runApp(const LeafDocApp());

class LeafDocApp extends StatelessWidget {
  const LeafDocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LeafDoc',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}