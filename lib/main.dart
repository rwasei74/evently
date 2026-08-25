import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/providers/app_config_provider.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_routes.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppConfigProvider(),
      child: const EventlyApp(),
    ),
  );
}

class EventlyApp extends StatelessWidget {
  const EventlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final configProvider = Provider.of<AppConfigProvider>(context);

    return MaterialApp(
      title: 'Evently',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: configProvider.themeMode,
      locale: configProvider.locale,
      initialRoute: AppRoutes.splash,
      routes: AppRoutes.routes,
    );
  }
}
