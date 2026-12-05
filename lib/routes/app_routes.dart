import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/recipe.dart';
import '../providers/cooking_provider.dart';
import '../screens/cooking_screen.dart';
import '../screens/explore_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/history_screen.dart';
import '../screens/home_shell.dart';
import '../screens/ingredients_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/recipe_detail_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/welcome_screen.dart';

abstract final class AppRoutes {
  static const welcome = '/';
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const explore = '/explore';
  static const favorites = '/favorites';
  static const profile = '/profile';
  static const recipe = '/recipe';
  static const ingredients = '/ingredients';
  static const cooking = '/cooking';
  static const history = '/history';
  static const myRecipes = '/my-recipes';
  static const settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Widget page;
    switch (settings.name) {
      case welcome:
        page = const WelcomeScreen();
      case onboarding:
        page = const OnboardingScreen();
      case home:
        page = const HomeShell();
      case explore:
        page = const Scaffold(body: ExploreScreen());
      case favorites:
        page = const Scaffold(body: FavoritesScreen());
      case profile:
        page = const Scaffold(body: ProfileScreen());
      case history:
        page = const HistoryScreen();
      case myRecipes:
        page = const HistoryScreen(title: 'My Recipes');
      case AppRoutes.settings:
        page = const SettingsScreen();
      case recipe || ingredients || cooking:
        final data = settings.arguments;
        if (data is! Recipe) {
          page = const Scaffold(
            body: Center(child: Text('This recipe could not be opened.')),
          );
        } else if (settings.name == recipe) {
          page = RecipeDetailScreen(recipe: data);
        } else {
          page = ChangeNotifierProvider(
            create: (_) => CookingProvider(data),
            child: settings.name == ingredients
                ? const IngredientsScreen()
                : const CookingScreen(),
          );
        }
      default:
        page = const Scaffold(body: Center(child: Text('Page not found.')));
    }
    return MaterialPageRoute(settings: settings, builder: (_) => page);
  }
}
