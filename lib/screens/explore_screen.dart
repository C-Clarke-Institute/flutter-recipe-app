
import 'package:flutter/material.dart';
import 'package:recipe/screens/recipe_screen.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Explorer Screen'),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/recipe');
                },
                child: Text('Navigate Recipe')
            ),
            ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/recipe');
                },
                child: Text('Navigate Recipe Replaced')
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
