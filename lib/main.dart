import 'package:flutter/material.dart';

import 'core/di/app_di.dart';
import 'core/router/app_router.dart';
import 'core/theme/default/light_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  AppDi.register();
  await AppDi.get.allReady();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.router,
      theme: LightTheme().data,
    );
  }
}
