import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/screens/home_screen.dart';
import 'package:supplyshare/screens/login_screen.dart';
import 'package:supplyshare/screens/onboarding_screen.dart';
import 'package:supplyshare/screens/register_screen.dart';
import 'package:supplyshare/screens/splash_screen.dart';

/// Centralized route names and route generator for SupplyShare.
class AppRoutes {
  const AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';

  /// Named routes registered in [MaterialApp].
  static Map<String, WidgetBuilder> get routes => <String, WidgetBuilder>{
        splash: (_) => const SplashScreen(),
        onboarding: (_) => const OnboardingScreen(),
        login: (_) => const LoginScreen(),
        register: (_) => const RegisterScreen(),
        home: (_) => const HomeScreen(),
      };
}
