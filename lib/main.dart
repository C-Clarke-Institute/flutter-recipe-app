import 'package:flutter/material.dart';
import 'package:recipe/screens/dashboard_screen.dart';
import 'package:recipe/screens/explore_screen.dart';
import 'package:recipe/screens/forget_password_screen.dart';
import 'package:recipe/screens/ingrediant_screen.dart';
import 'package:recipe/screens/login_screen.dart';
import 'package:recipe/screens/otp_screen.dart';
import 'package:recipe/screens/recipe_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: '/login',
      routes: {
        '/' : ( context) => DashboardScreen(),
        '/explore' : ( context ) => ExploreScreen(),
        '/recipe' : ( context ) => RecipeScreen(),
        '/ingrediant' : ( context ) => IngrediantScreen(),
        '/login' : ( context) => LoginScreen(),
        '/forget-password' : ( context) => ForgetPasswordScreen(),
        '/otp' : ( context) => OtpScreen(),
      },
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}

