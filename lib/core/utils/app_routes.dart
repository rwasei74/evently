import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';

abstract class AppRoutes {
  static const String splash = '/';
  static const String personalize = '/personalize';
  static const String onboarding = '/onboarding';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
      };
}
