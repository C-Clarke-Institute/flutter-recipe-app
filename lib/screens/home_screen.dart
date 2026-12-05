import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../providers/recipe_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/category_chips.dart';
import '../widgets/recipe_card.dart';
import '../widgets/recipe_states.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    final popular = provider.recipes.take(6).toList();
    return SafeArea(child: RefreshIndicator(onRefresh: provider.loadRecipes, child: ListView(padding: const EdgeInsets.fromLTRB(20, 20, 20, 28), children: [
      Row(children: [const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Good morning, Prashan 👋', style: TextStyle(color: AppColors.muted)), SizedBox(height: 7), Text('What would you like to cook today?', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800, color: AppColors.ink))])), CircleAvatar(backgroundColor: Colors.white, child: IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: AppColors.ink)))]),
      const SizedBox(height: 20),
      TextField(onChanged: provider.updateSearch, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search recipes, ingredients...')),
      const SizedBox(height: 26),
      Row(children: [const Expanded(child: Text('Popular recipes', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800))), TextButton(onPressed: () => Navigator.pushNamed(context, AppRoutes.explore), child: const Text('View all'))]),
      const SizedBox(height: 12),
      if (provider.isLoading) const RecipeLoading() else if (popular.isEmpty) const RecipeEmpty() else SizedBox(height: 220, child: ListView.separated(scrollDirection: Axis.horizontal, itemCount: popular.length, separatorBuilder: (_, index) => const SizedBox(width: 14), itemBuilder: (_, i) => RecipeCard(recipe: popular[i]))),
      const SizedBox(height: 26), const Text('Categories', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800)), const SizedBox(height: 12), const CategoryChips(),
    ])));
  }
}
