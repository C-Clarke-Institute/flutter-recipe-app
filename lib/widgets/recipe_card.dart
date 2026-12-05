import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../models/recipe.dart';
import '../providers/recipe_provider.dart';
import '../routes/app_routes.dart';

class RecipeCard extends StatelessWidget {
  const RecipeCard({super.key, required this.recipe});
  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    final isFavorite = context.watch<RecipeProvider>().isFavorite(recipe);
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, AppRoutes.recipe, arguments: recipe),
      child: SizedBox(
        width: 170,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Expanded(
            child: Stack(children: [
              _RecipeImage(recipe.image),
              Positioned(
                top: 10,
                right: 10,
                child: CircleAvatar(
                  radius: 15,
                  backgroundColor: Colors.white,
                  child: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, size: 18, color: AppColors.orange),
                ),
              ),
            ]),
          ),
          const SizedBox(height: 8),
          Text(recipe.name, maxLines: 2, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text('★ ${recipe.rating.toStringAsFixed(1)}  •  ${recipe.minutes} min', style: const TextStyle(color: AppColors.muted, fontSize: 12)),
        ]),
      ),
    );
  }
}

class _RecipeImage extends StatelessWidget {
  const _RecipeImage(this.url);
  final String url;
  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Image.network(url, width: double.infinity, fit: BoxFit.cover, errorBuilder: (context, error, stackTrace) => Image.asset('assets/recipes/creamy_garlic_pasta.jpg', fit: BoxFit.cover)),
      );
}
