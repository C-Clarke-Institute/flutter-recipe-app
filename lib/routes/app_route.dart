
import 'package:flutter/material.dart';
import 'package:recipe/screens/dashboard_screen.dart';
import 'package:recipe/screens/explore_screen.dart';

import '../screens/app_shell.dart';
import '../screens/onboarding_screen.dart';

abstract final class AppRoutes {

  static const onboarding = '/';
  static const home = '/home';
  static const explore = '/explore';
  static const recipe = '/recipe';
  static const ingredient = '/ingredient';
  static const login = '/login';
  static const forgetPassword = '/forget-password';
  static const otp = '/otp';

  static Route<dynamic> onGenerateRoute( RouteSettings settings ) {
    switch ( settings.name ) {
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen() );
      case home:
        return MaterialPageRoute(builder: (_) => const AppShell() );
      default:
        return _errorRoute('Page not found');
    }
  }

  static MaterialPageRoute<void> _errorRoute( String message ) => MaterialPageRoute(builder:
  (context) => Scaffold( body: Center( child:  Text( message ),), ));

}