import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/recipe_provider.dart';
import '../widgets/recipe_list_tile.dart';
import '../widgets/recipe_states.dart';
import '../widgets/savor_components.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<RecipeProvider>().favorites;
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(22, 32, 22, 24),
        children: [
          Row(
            children: [
              const SavorIcon('heart', active: true, size: 25),
              const SizedBox(width: 10),
              Text('Favorites', style: Theme.of(context).textTheme.titleLarge),
            ],
          ),
          const SizedBox(height: 24),
          if (favorites.isEmpty)
            const RecipeEmpty(
              title: 'No favorites yet',
              message: 'Tap the heart on any recipe to save it here.',
              favorites: true,
            )
          else
            ...favorites.map(
              (recipe) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: RecipeListTile(recipe: recipe),
              ),
            ),
        ],
      ),
    );
  }
}
