import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';
import 'providers/recipe_provider.dart';
import 'routes/app_routes.dart';
import 'services/recipe_service.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => RecipeProvider(RecipeService())..loadRecipes(),
      child: const SavorApp(),
    ),
  );
}

class SavorApp extends StatelessWidget {
  const SavorApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Savor',
        theme: buildAppTheme(),
        initialRoute: AppRoutes.onboarding,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      );
}
