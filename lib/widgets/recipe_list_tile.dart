import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../models/recipe.dart';
import '../routes/app_routes.dart';

class RecipeListTile extends StatelessWidget {
  const RecipeListTile({super.key, required this.recipe});
  final Recipe recipe;
  @override
  Widget build(BuildContext context) => ListTile(
        onTap: () => Navigator.pushNamed(context, AppRoutes.recipe, arguments: recipe),
        tileColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(recipe.image, width: 58, height: 58, fit: BoxFit.cover)),
        title: Text(recipe.name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('★ ${recipe.rating.toStringAsFixed(1)}  •  ${recipe.minutes} min'),
        trailing: const Icon(Icons.favorite, color: AppColors.orange),
      );
}
