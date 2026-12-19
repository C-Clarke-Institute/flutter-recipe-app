import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:recipe/core/network/api_service.dart';
import 'package:recipe/providers/app_state_provider.dart';
import 'package:recipe/providers/counter_provider.dart';
import 'package:recipe/providers/recipe_provider.dart';
import 'package:recipe/providers/theme_provider.dart';
import 'package:recipe/routes/app_route.dart';
import 'package:recipe/screens/dashboard_screen.dart';
import 'package:recipe/screens/explore_screen.dart';
import 'package:recipe/screens/forget_password_screen.dart';
import 'package:recipe/screens/ingrediant_screen.dart';
import 'package:recipe/screens/login_screen.dart';
import 'package:recipe/screens/otp_screen.dart';
import 'package:recipe/screens/recipe_screen.dart';
import 'package:recipe/services/recipe_service.dart';

void main() {
  runApp(
    MultiProvider(
        providers: [
          Provider<http.Client>(
            create: (_) => http.Client(),
            dispose: (_, client) => client.close(),
          ),
          Provider<ApiService>(
            create: (context) => ApiService(
                client: context.read<http.Client>(),
                baseUrl: 'https://dummyjson.com'),
          ),
          Provider<RecipeService>(
            create: (context) => RecipeService(
                apiService: context.read<ApiService>()
            ),
          ),
          ChangeNotifierProvider(
              create: ( context ) => AppStateProvider()
          ),
          ChangeNotifierProvider(
            create: ( context) => ThemeProvider(),
          ),
          ChangeNotifierProvider(
            create: ( context) => CounterProvider(),
          ),
          ChangeNotifierProvider(
              create: ( context ) => RecipeProvider(
                recipeService:  context.read<RecipeService>()
              )..loadPopularRecipe(),
          )
        ],
      child: MyApp(),
    )


  );

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.onboarding,
      onGenerateRoute: AppRoutes.onGenerateRoute,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}

