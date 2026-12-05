import 'package:flutter/foundation.dart';

import '../models/recipe.dart';
import '../services/recipe_service.dart';

class RecipeProvider extends ChangeNotifier {
  RecipeProvider(this._service);

  final RecipeService _service;
  final List<Recipe> _recipes = [];
  final Set<int> _favoriteIds = {};

  bool isLoading = false;
  String? errorMessage;
  String searchQuery = '';
  String selectedCategory = 'All';

  List<Recipe> get recipes => List.unmodifiable(_recipes);
  List<Recipe> get favorites => _recipes.where((r) => _favoriteIds.contains(r.id)).toList();

  List<Recipe> get filteredRecipes => _recipes.where((recipe) {
        final query = searchQuery.trim().toLowerCase();
        final matchesSearch = query.isEmpty ||
            recipe.name.toLowerCase().contains(query) ||
            recipe.ingredients.any((item) => item.toLowerCase().contains(query));
        final matchesCategory = selectedCategory == 'All' ||
            recipe.mealType.any((meal) => meal.toLowerCase() == selectedCategory.toLowerCase());
        return matchesSearch && matchesCategory;
      }).toList();

  Future<void> loadRecipes() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      _recipes
        ..clear()
        ..addAll(await _service.fetchRecipes());
    } catch (_) {
      errorMessage = 'Recipes are taking a little longer to arrive.';
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void updateSearch(String value) {
    searchQuery = value;
    notifyListeners();
  }

  void selectCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  bool isFavorite(Recipe recipe) => _favoriteIds.contains(recipe.id);

  void toggleFavorite(Recipe recipe) {
    if (isFavorite(recipe)) {
      _favoriteIds.remove(recipe.id);
    } else {
      _favoriteIds.add(recipe.id);
    }
    notifyListeners();
  }
}
