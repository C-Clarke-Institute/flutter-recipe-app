import 'package:flutter/material.dart';

import '../models/recipe.dart';
import '../screens/home_shell.dart';
import '../screens/onboarding_screen.dart';
import '../screens/recipe_detail_screen.dart';
import '../screens/explore_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/profile_screen.dart';

abstract final class AppRoutes {
  static const onboarding = '/';
  static const home = '/home';
  static const explore = '/explore';
  static const favorites = '/favorites';
  static const profile = '/profile';
  static const recipe = '/recipe';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeShell());
      case explore:
        return MaterialPageRoute(builder: (_) => const ExploreScreen());
      case favorites:
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case recipe:
        final recipe = settings.arguments;
        if (recipe is! Recipe) {
          return _errorRoute('A recipe is required to open this page.');
        }
        return MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: recipe));
      default:
        return _errorRoute('Page not found.');
    }
  }

  static MaterialPageRoute<void> _errorRoute(String message) => MaterialPageRoute(
        builder: (_) => Scaffold(body: Center(child: Text(message))),
      );
}
