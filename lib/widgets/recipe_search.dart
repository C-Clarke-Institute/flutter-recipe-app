import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/app_theme.dart';
import '../providers/recipe_provider.dart';
import 'savor_components.dart';

class RecipeSearch extends StatefulWidget {
  const RecipeSearch({super.key, this.openExplore = false});
  final bool openExplore;
  @override
  State<RecipeSearch> createState() => _RecipeSearchState();
}

class _RecipeSearchState extends State<RecipeSearch> {
  late final _controller = TextEditingController(
    text: context.read<RecipeProvider>().searchQuery,
  );
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<RecipeProvider>();
    if (_controller.text != provider.searchQuery) {
      _controller.value = TextEditingValue(
        text: provider.searchQuery,
        selection: TextSelection.collapsed(offset: provider.searchQuery.length),
      );
    }
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        boxShadow: AppColors.shadow,
      ),
      child: TextField(
        controller: _controller,
        readOnly: widget.openExplore,
        onTap: widget.openExplore ? provider.openSearch : null,
        onChanged: provider.updateSearch,
        style: const TextStyle(fontSize: 13),
        decoration: InputDecoration(
          hintText: 'Search recipes, ingredients...',
          hintStyle: const TextStyle(color: AppColors.muted, fontSize: 12),
          prefixIcon: const Padding(
            padding: EdgeInsets.all(13),
            child: SavorIcon('search', size: 21),
          ),
          suffixIcon: IconButton(
            tooltip: provider.quickRecipesOnly
                ? 'Show all cooking times'
                : 'Only recipes under 30 minutes',
            onPressed: () {
              provider.setQuickRecipes(!provider.quickRecipesOnly);
              if (widget.openExplore) provider.selectTab(1);
            },
            icon: SavorIcon(
              'filter',
              active: provider.quickRecipesOnly,
              size: 20,
            ),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
    );
  }
}
