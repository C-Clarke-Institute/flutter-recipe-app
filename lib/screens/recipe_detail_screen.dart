import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';

class RecipeDetailScreen extends StatelessWidget {
  const RecipeDetailScreen({super.key, required this.recipe});
  final Recipe recipe;
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    return Scaffold(body: CustomScrollView(slivers: [
      SliverAppBar(expandedHeight: 300, pinned: true, backgroundColor: AppColors.orange, flexibleSpace: FlexibleSpaceBar(background: Image.network(recipe.image, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Image.asset('assets/recipes/creamy_garlic_pasta.jpg', fit: BoxFit.cover))), actions: [IconButton(onPressed: () => provider.toggleFavorite(recipe), icon: Icon(provider.isFavorite(recipe) ? Icons.favorite : Icons.favorite_border))]),
      SliverToBoxAdapter(child: Padding(padding: const EdgeInsets.fromLTRB(20, 22, 20, 30), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(recipe.name, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800)), const SizedBox(height: 10), Text('★ ${recipe.rating.toStringAsFixed(1)}   •   Easy   •   ${recipe.servings} servings   •   ${recipe.minutes} min', style: const TextStyle(color: AppColors.muted)), const SizedBox(height: 26),
        const Text('Ingredients', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), ...recipe.ingredients.map((item) => ListTile(contentPadding: EdgeInsets.zero, leading: const Icon(Icons.check_circle_outline, color: AppColors.orange), title: Text(item))), const SizedBox(height: 10),
        const Text('Cooking steps', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)), ...recipe.instructions.asMap().entries.map((entry) => Padding(padding: const EdgeInsets.symmetric(vertical: 8), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [CircleAvatar(radius: 13, backgroundColor: AppColors.orange, child: Text('${entry.key + 1}', style: const TextStyle(color: Colors.white, fontSize: 12))), const SizedBox(width: 12), Expanded(child: Text(entry.value, style: const TextStyle(height: 1.4)))]))), const SizedBox(height: 20), SizedBox(width: double.infinity, height: 54, child: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.soup_kitchen_outlined), label: const Text('Start Cooking'))),
      ]))),
    ]));
  }
}
