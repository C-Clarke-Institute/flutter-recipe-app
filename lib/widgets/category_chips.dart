import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/app_theme.dart';
import '../providers/recipe_provider.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key});
  static const categories = ['All', 'Breakfast', 'Lunch', 'Dinner', 'Dessert'];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    return Wrap(
      spacing: 8,
      children: categories
          .map((category) => ChoiceChip(
                label: Text(category),
                selected: provider.selectedCategory == category,
                selectedColor: AppColors.orange,
                labelStyle: TextStyle(
                  color: provider.selectedCategory == category ? Colors.white : AppColors.ink,
                ),
                onSelected: (_) => provider.selectCategory(category),
              ))
          .toList(),
    );
  }
}
