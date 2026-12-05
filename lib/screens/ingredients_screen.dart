import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cooking_provider.dart';
import '../widgets/ingredient_row.dart';

class IngredientsScreen extends StatelessWidget {
  const IngredientsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final session = context.watch<CookingProvider>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ingredients'),
        leading: IconButton(
          tooltip: 'Back',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.chevron_left_rounded, size: 29),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFCFA),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              children: session.recipe.ingredients
                  .asMap()
                  .entries
                  .map(
                    (entry) => IngredientRow(
                      ingredient: entry.value,
                      checked: session.checkedIngredients.contains(entry.key),
                      onTap: () => session.toggleIngredient(entry.key),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
