import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';
import '../routes/app_routes.dart';
import 'recipe_image.dart';
import 'savor_components.dart';

class RecipeListTile extends StatelessWidget {
  const RecipeListTile({
    super.key,
    required this.recipe,
    this.showHeart = true,
  });
  final Recipe recipe;
  final bool showHeart;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Color(0x08000000),
          blurRadius: 10,
          offset: Offset(0, 4),
        ),
      ],
    ),
    child: InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () =>
          Navigator.pushNamed(context, AppRoutes.recipe, arguments: recipe),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: SizedBox(
                width: 76,
                height: 76,
                child: RecipeImage(recipe.image),
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    maxLines: 2,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      RatingLabel(recipe.rating, size: 12),
                      const SizedBox(width: 7),
                      Text(
                        '•  ${recipe.totalMinutes} min',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (showHeart)
              IconButton(
                tooltip: 'Remove from favorites',
                onPressed: () =>
                    context.read<RecipeProvider>().toggleFavorite(recipe),
                icon: const Icon(
                  Icons.favorite,
                  color: AppColors.orange,
                  size: 25,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}
