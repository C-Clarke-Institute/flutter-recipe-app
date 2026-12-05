import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/recipe_provider.dart';
import '../widgets/category_chips.dart';
import '../widgets/recipe_card.dart';
import '../widgets/recipe_search.dart';
import '../widgets/recipe_states.dart';
import '../widgets/savor_components.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    final popular = provider.recipes.take(2).toList();
    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        color: AppColors.orange,
        onRefresh: provider.loadRecipes,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  padding: EdgeInsets.zero,
                  alignment: Alignment.centerLeft,
                  tooltip: 'Open profile',
                  onPressed: () => provider.selectTab(3),
                  icon: const SavorIcon('menu', size: 24),
                ),
                IconButton(
                  tooltip: 'Cooking activity',
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    builder: (context) => const SafeArea(
                      child: Padding(
                        padding: EdgeInsets.all(28),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SavorIcon('bell', active: true, size: 32),
                            SizedBox(height: 14),
                            Text(
                              'Ready for something delicious?',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Explore a recipe and start cooking. Your next favorite meal is waiting.',
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  icon: const Badge(
                    smallSize: 8,
                    backgroundColor: AppColors.orange,
                    child: SavorIcon('bell', size: 25),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            const Text(
              'Good Morning, Prashan 👋',
              style: TextStyle(fontSize: 14, color: Color(0xFF6E6965)),
            ),
            const SizedBox(height: 10),
            Text.rich(
              const TextSpan(
                children: [
                  TextSpan(text: 'What would you like to\n'),
                  TextSpan(
                    text: 'cook',
                    style: TextStyle(color: AppColors.orange),
                  ),
                  TextSpan(text: ' today? 👨🏻‍🍳'),
                ],
              ),
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 21),
            const RecipeSearch(openExplore: true),
            const SizedBox(height: 17),
            SectionHeading(
              'Popular Recipes',
              action: 'View all',
              onAction: () => provider.browseCategory('All'),
            ),
            const SizedBox(height: 12),
            if (provider.isLoading)
              const RecipeLoading()
            else if (provider.errorMessage != null && popular.isEmpty)
              RecipeEmpty(
                title: 'Couldn’t load recipes',
                message: provider.errorMessage!,
                onRetry: provider.loadRecipes,
              )
            else if (popular.isEmpty)
              const RecipeEmpty()
            else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: RecipeCard(recipe: popular[0])),
                  const SizedBox(width: 16),
                  if (popular.length > 1)
                    Expanded(child: RecipeCard(recipe: popular[1]))
                  else
                    const Spacer(),
                ],
              ),
            const SizedBox(height: 24),
            const SectionHeading('Categories'),
            const SizedBox(height: 12),
            const CategoryChips(tiles: true),
          ],
        ),
      ),
    );
  }
}
