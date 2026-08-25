import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/onboarding/personalize_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';

abstract class AppRoutes {
  static const String splash = '/';
  static const String personalize = '/personalize';
  static const String onboarding = '/onboarding';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        personalize: (context) => const PersonalizeScreen(),
        onboarding: (context) => const OnboardingScreen(),
      };
}
