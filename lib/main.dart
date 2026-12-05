import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'core/app_theme.dart';
import 'providers/recipe_provider.dart';
import 'routes/app_routes.dart';
import 'services/recipe_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: AppColors.cream,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const SavorApp());
}

class SavorApp extends StatelessWidget {
  const SavorApp({
    super.key,
    this.recipeService,
    this.initialRoute = AppRoutes.welcome,
  });
  final RecipeService? recipeService;
  final String initialRoute;

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
    create: (_) =>
        RecipeProvider(recipeService ?? RecipeService())..loadRecipes(),
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Savor',
      theme: buildAppTheme(),
      initialRoute: initialRoute,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      builder: (context, child) => ColoredBox(
        color: const Color(0xFFEFE7E1),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.dark.copyWith(
                statusBarColor: Colors.transparent,
                systemNavigationBarColor: AppColors.cream,
              ),
              child: child!,
            ),
          ),
        ),
      ),
    ),
  );
}
