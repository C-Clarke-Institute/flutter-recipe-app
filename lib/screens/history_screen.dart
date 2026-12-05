import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/recipe_provider.dart';
import '../widgets/recipe_list_tile.dart';
import '../widgets/recipe_states.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key, this.title = 'Cooking History'});
  final String title;
  @override
  Widget build(BuildContext context) {
    final history = context.watch<RecipeProvider>().cookingHistory;
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (history.isEmpty)
            const RecipeEmpty(
              title: 'Your cooking story starts here',
              message:
                  'Finish a recipe’s cooking steps to add it to your history.',
            )
          else
            ...history.map(
              (recipe) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: RecipeListTile(recipe: recipe, showHeart: false),
              ),
            ),
        ],
      ),
    );
  }
}
