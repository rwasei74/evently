import 'package:flutter/material.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/onboarding/personalize_screen.dart';
import '../../screens/onboarding/onboarding_screen.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/auth/forget_password_screen.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/events/add_event_screen.dart';
import '../../screens/events/event_details_screen.dart';
import '../../screens/events/edit_event_screen.dart';
import '../../screens/home/models/event_model.dart';

abstract class AppRoutes {
  static const String splash = '/';
  static const String personalize = '/personalize';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgetPassword = '/forget-password';
  static const String home = '/home';
  static const String addEvent = '/add-event';
  static const String eventDetails = '/event-details';
  static const String editEvent = '/edit-event';

  static Map<String, WidgetBuilder> get routes => {
        splash: (context) => const SplashScreen(),
        personalize: (context) => const PersonalizeScreen(),
        onboarding: (context) => const OnboardingScreen(),
        login: (context) => const LoginScreen(),
        register: (context) => const RegisterScreen(),
        forgetPassword: (context) => const ForgetPasswordScreen(),
        home: (context) => const HomeScreen(),
        addEvent: (context) => const AddEventScreen(),
        eventDetails: (context) {
          final event = ModalRoute.of(context)?.settings.arguments;
          if (event is EventModel) {
            return EventDetailsScreen(event: event);
          }
          // لو ما في event مرّر → ارجع للخلف
          Navigator.of(context).pop();
          return const SizedBox.shrink();
        },
        editEvent: (context) => const EditEventScreen(),
      };
}
