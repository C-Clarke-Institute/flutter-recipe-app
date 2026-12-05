import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/recipe_provider.dart';
import '../widgets/category_chips.dart';
import '../widgets/recipe_card.dart';
import '../widgets/recipe_search.dart';
import '../widgets/recipe_states.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  bool searchVisible = false;
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    final recipes = provider.filteredRecipes;
    return SafeArea(
      bottom: false,
      child: RefreshIndicator(
        onRefresh: provider.loadRecipes,
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Explore Recipes',
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ),
                        IconButton(
                          tooltip: 'Search recipes',
                          onPressed: () =>
                              setState(() => searchVisible = !searchVisible),
                          icon: const Icon(Icons.search_rounded, size: 23),
                        ),
                      ],
                    ),
                    if (searchVisible ||
                        provider.searchVisible ||
                        provider.searchQuery.isNotEmpty ||
                        provider.quickRecipesOnly) ...[
                      const SizedBox(height: 8),
                      const RecipeSearch(),
                      const SizedBox(height: 14),
                    ],
                    const SizedBox(height: 10),
                    const CategoryChips(),
                    const SizedBox(height: 25),
                    if (provider.quickRecipesOnly)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: Text(
                          'Ready in 30 minutes or less',
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.orange,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (provider.isLoading)
              const SliverToBoxAdapter(child: RecipeLoading())
            else if (provider.errorMessage != null && recipes.isEmpty)
              SliverToBoxAdapter(
                child: RecipeEmpty(
                  title: 'Couldn’t load recipes',
                  message: provider.errorMessage!,
                  onRetry: provider.loadRecipes,
                ),
              )
            else if (recipes.isEmpty)
              const SliverToBoxAdapter(child: RecipeEmpty())
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                sliver: SliverLayoutBuilder(
                  builder: (context, constraints) => SliverGrid.builder(
                    itemCount: recipes.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: constraints.crossAxisExtent > 600 ? 3 : 2,
                      mainAxisExtent:
                          ((constraints.crossAxisExtent - 16) / 2) + 78,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 8,
                    ),
                    itemBuilder: (context, index) =>
                        RecipeCard(recipe: recipes[index]),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
