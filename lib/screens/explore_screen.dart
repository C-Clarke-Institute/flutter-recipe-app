import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/recipe_provider.dart';
import '../widgets/category_chips.dart';
import '../widgets/recipe_card.dart';
import '../widgets/recipe_states.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    final recipes = provider.filteredRecipes;
    return SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
      const Text('Explore Recipes', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800)), const SizedBox(height: 18),
      TextField(onChanged: provider.updateSearch, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search recipes...')), const SizedBox(height: 18), const CategoryChips(), const SizedBox(height: 18),
      if (provider.isLoading) const RecipeLoading() else if (recipes.isEmpty) const RecipeEmpty() else GridView.builder(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), itemCount: recipes.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: .72, crossAxisSpacing: 14, mainAxisSpacing: 14), itemBuilder: (_, i) => RecipeCard(recipe: recipes[i])),
    ]));
  }
}
