
import 'package:flutter/material.dart';
import 'package:recipe/screens/ingrediant_screen.dart';

class RecipeScreen extends StatelessWidget {
  const RecipeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Recipe Screen'),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/ingrediant');
                },
                child: Text('Navigate Ingrediant')

            ),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/ingrediant');
                },
                child: Text('Navigate Ingrediant Replaced')
            ),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/');
                },
                child: Text('Dashboard')
            ),
            ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Back')
            )
          ],
        ),
      ),
    );
  }
}
