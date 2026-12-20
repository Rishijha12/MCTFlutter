import 'package:material_ui/material_ui.dart';

import 'theme/app_theme.dart';
import '../features/auth/data/society_api_manager.dart';
import '../features/onboarding/presentation/splash_screen.dart';

class MyctApp extends StatelessWidget {
  const MyctApp({super.key});

  static const demoMode = bool.fromEnvironment(
    'MYCT_DEMO_MODE',
    defaultValue: true,
  );

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'MYCT Society',
    debugShowCheckedModeBanner: false,
    theme: AppTheme.light,
    home: SplashScreen(api: SocietyApiManager(demoMode: demoMode)),
  );
}
