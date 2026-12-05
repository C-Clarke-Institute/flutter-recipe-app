import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';
import '../routes/app_routes.dart';
import 'recipe_image.dart';
import 'savor_components.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe});
  final Recipe recipe;
  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.recipe, arguments: recipe),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  RecipeImage(recipe.image),
                  Positioned(
                    top: 11,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .96),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '${recipe.totalMinutes} min',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: IconButton(
                      tooltip: provider.isFavorite(recipe)
                          ? 'Remove from favorites'
                          : 'Save recipe',
                      onPressed: () => provider.toggleFavorite(recipe),
                      icon: Stack(
                        children: [
                          const Icon(
                            Icons.favorite,
                            color: Colors.white,
                            size: 27,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(3),
                            child: Icon(
                              provider.isFavorite(recipe)
                                  ? Icons.favorite
                                  : Icons.favorite_border,
                              size: 21,
                              color: provider.isFavorite(recipe)
                                  ? AppColors.orange
                                  : const Color(0xFF755442),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  recipe.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const SizedBox(width: 3),
              RatingLabel(recipe.rating, size: 11),
            ],
          ),
        ],
      ),
    );
  }
}
