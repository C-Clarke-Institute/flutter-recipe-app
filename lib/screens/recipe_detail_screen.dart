import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';
import '../routes/app_routes.dart';
import '../widgets/ingredient_row.dart';
import '../widgets/recipe_image.dart';
import '../widgets/savor_components.dart';

class RecipeDetailScreen extends StatelessWidget {
  const RecipeDetailScreen({super.key, required this.recipe});
  final Recipe recipe;
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    final photoHeight = (MediaQuery.sizeOf(context).height * .45).clamp(
      260.0,
      360.0,
    );
    void startCooking() =>
        Navigator.pushNamed(context, AppRoutes.cooking, arguments: recipe);
    return Scaffold(
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
          child: OrangeButton(
            onPressed: startCooking,
            label: 'Start Cooking',
            icon: const SavorIcon('chef_hat', color: Colors.white, size: 25),
          ),
        ),
      ),
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Stack(
                  children: [
                    SizedBox(
                      height: photoHeight,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          RecipeImage(recipe.image),
                          const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.center,
                                colors: [Color(0x20000000), Colors.transparent],
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 48,
                            left: 25,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 13,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(22),
                              ),
                              child: Text(
                                '${recipe.totalMinutes} min',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 42,
                            right: 24,
                            child: RoundButton(
                              size: 49,
                              onPressed: startCooking,
                              tooltip: 'Open cooking steps',
                              child: const Icon(
                                Icons.play_arrow_rounded,
                                color: AppColors.amber,
                                size: 34,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: photoHeight - 30),
                      child: Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: AppColors.cream,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(34),
                          ),
                        ),
                        padding: const EdgeInsets.fromLTRB(24, 22, 24, 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              recipe.name,
                              style: Theme.of(
                                context,
                              ).textTheme.titleLarge?.copyWith(fontSize: 25),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 12,
                              runSpacing: 6,
                              crossAxisAlignment: WrapCrossAlignment.center,
                              children: [
                                RatingLabel(recipe.rating),
                                const Text(
                                  '•',
                                  style: TextStyle(color: AppColors.muted),
                                ),
                                Text(
                                  recipe.difficulty,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const Text(
                                  '•',
                                  style: TextStyle(color: AppColors.muted),
                                ),
                                Text(
                                  '${recipe.servings} Servings',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              recipe.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 13, height: 1.5),
                            ),
                            const SizedBox(height: 10),
                            SectionHeading(
                              'Ingredients',
                              action: 'View all',
                              onAction: () => Navigator.pushNamed(
                                context,
                                AppRoutes.ingredients,
                                arguments: recipe,
                              ),
                            ),
                            ...recipe.ingredients
                                .take(4)
                                .map(
                                  (ingredient) => IngredientRow(
                                    ingredient: ingredient,
                                    compact: true,
                                  ),
                                ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Positioned(
            top: MediaQuery.paddingOf(context).top + 12,
            left: 20,
            right: 20,
            child: Row(
              children: [
                RoundButton(
                  size: 38,
                  onPressed: () => Navigator.pop(context),
                  tooltip: 'Back',
                  child: const Icon(Icons.chevron_left_rounded, size: 30),
                ),
                const Spacer(),
                RoundButton(
                  size: 38,
                  onPressed: () => provider.toggleFavorite(recipe),
                  tooltip: provider.isFavorite(recipe)
                      ? 'Remove from favorites'
                      : 'Save recipe',
                  child: Icon(
                    provider.isFavorite(recipe)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: provider.isFavorite(recipe)
                        ? AppColors.orange
                        : AppColors.ink,
                    size: 23,
                  ),
                ),
                const SizedBox(width: 10),
                RoundButton(
                  size: 38,
                  onPressed: () async {
                    await Clipboard.setData(
                      ClipboardData(
                        text:
                            '${recipe.name}\nhttps://dummyjson.com/recipes/${recipe.id}',
                      ),
                    );
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Recipe link copied')),
                      );
                    }
                  },
                  tooltip: 'Copy recipe link',
                  child: const SavorIcon('share', size: 23),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
