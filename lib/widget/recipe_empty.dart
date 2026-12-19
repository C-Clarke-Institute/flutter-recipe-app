
import 'package:flutter/material.dart';

class RecipeEmpty extends StatelessWidget {
  const RecipeEmpty({super.key, this.title = 'No recipe found', this.message = 'Try a different search'});

  final String title, message;

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: const EdgeInsets.symmetric( vertical: 45, horizontal: 24),
        child: Column(
          children: [
            Image.asset(
              'assets/icons/png/empty_cart.png',
              width: 150,
              height: 150,
              fit: BoxFit.contain,
            ),
            const SizedBox( height: 24,),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox( height: 8,),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle( color: Colors.grey),
            )
          ],
        ),
    );
  }
}
