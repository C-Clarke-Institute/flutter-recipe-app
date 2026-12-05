import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/recipe_provider.dart';
import '../widgets/recipe_list_tile.dart';
import '../widgets/recipe_states.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<RecipeProvider>().favorites;
    return SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [const Text('Favorites', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)), const SizedBox(height: 20), if (favorites.isEmpty) const RecipeEmpty(title: 'No favorites yet', message: 'Tap the heart on a recipe to save it here.') else ...favorites.map((recipe) => Padding(padding: const EdgeInsets.only(bottom: 12), child: RecipeListTile(recipe: recipe)))]));
  }
}
