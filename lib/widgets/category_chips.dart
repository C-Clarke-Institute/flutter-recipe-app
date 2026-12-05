import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/recipe_provider.dart';
import 'savor_components.dart';

class CategoryChips extends StatelessWidget {
  const CategoryChips({super.key, this.tiles = false});
  final bool tiles;
  static const categories = ['All', 'Breakfast', 'Lunch', 'Dinner', 'Dessert'];
  static const icons = ['grid', 'breakfast', 'lunch', 'dinner', 'dessert'];

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    if (tiles) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(categories.length, (index) {
          final selected = provider.selectedCategory == categories[index];
          return Expanded(
            child: GestureDetector(
              onTap: () => provider.browseCategory(categories[index]),
              child: Column(
                children: [
                  Container(
                    width: 55,
                    height: 52,
                    decoration: BoxDecoration(
                      color: selected ? null : const Color(0xFFF1EAE5),
                      gradient: selected ? AppColors.gradient : null,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Center(
                      child: SavorIcon(
                        icons[index],
                        size: 27,
                        color: selected ? Colors.white : null,
                      ),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Text(
                    categories[index],
                    style: TextStyle(
                      fontSize: 10,
                      color: selected ? AppColors.orange : AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      );
    }
    return SizedBox(
      height: 38,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, index) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final selected = provider.selectedCategory == categories[index];
          return DecoratedBox(
            decoration: BoxDecoration(
              color: selected ? null : const Color(0xFFEFE8E3),
              gradient: selected ? AppColors.gradient : null,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(24),
                onTap: () => provider.selectCategory(categories[index]),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 21,
                    vertical: 10,
                  ),
                  child: Text(
                    categories[index],
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : AppColors.ink,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
