import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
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

void main() {
  runApp(
    MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: ( context) => ThemeProvider(),
          ),
          ChangeNotifierProvider(
            create: ( context) => CounterProvider(),
          ),
          ChangeNotifierProvider(
              create: ( context ) => RecipeProvider(),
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

