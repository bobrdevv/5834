import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_core/app_constants/app_texts.dart';
import 'app_core/app_design/app_theme.dart';
import 'app_navigation/app_router.dart';
import 'di.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await setupDi();
  runApp(const DeepLootApp());
}

class DeepLootApp extends StatelessWidget {
  const DeepLootApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppTexts.platformAppName,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
      debugShowCheckedModeBanner: false,
    );
  }
}
