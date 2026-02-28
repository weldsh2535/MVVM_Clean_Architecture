import 'package:flutter/material.dart';
import 'config/app_config.dart';
import 'routing/app_router.dart';
import 'ui/themes/app_theme.dart';

void main() {
  AppConfig.setEnvironment(Environment.production);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'My App',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      routerConfig: _appRouter.router,
      debugShowCheckedModeBanner: false,
    );
  }
}