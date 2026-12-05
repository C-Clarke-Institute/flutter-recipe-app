import 'package:flutter/foundation.dart';

import '../models/recipe.dart';
import '../services/recipe_service.dart';

class RecipeProvider extends ChangeNotifier {
  RecipeProvider(this._service);

  final RecipeService _service;
  final List<Recipe> _recipes = [];
  final Set<int> _favoriteIds = {};
  final List<int> _cookedIds = [];
  int selectedTab = 0;
  bool quickRecipesOnly = false;
  bool searchVisible = false;

  bool isLoading = false;
  String? errorMessage;
  String searchQuery = '';
  String selectedCategory = 'All';

  List<Recipe> get recipes => List.unmodifiable(_recipes);
  List<Recipe> get favorites =>
      _recipes.where((r) => _favoriteIds.contains(r.id)).toList();
  List<Recipe> get cookingHistory => _cookedIds
      .map((id) => _recipes.where((r) => r.id == id).firstOrNull)
      .whereType<Recipe>()
      .toList();

  List<Recipe> get filteredRecipes => _recipes.where((recipe) {
    final query = searchQuery.trim().toLowerCase();
    final matchesSearch =
        query.isEmpty ||
        recipe.name.toLowerCase().contains(query) ||
        recipe.ingredients.any((item) => item.toLowerCase().contains(query));
    final matchesCategory =
        selectedCategory == 'All' ||
        recipe.mealType.any(
          (meal) => meal.toLowerCase() == selectedCategory.toLowerCase(),
        );
    return matchesSearch &&
        matchesCategory &&
        (!quickRecipesOnly || recipe.totalMinutes <= 30);
  }).toList();

  Future<void> loadRecipes() async {
    if (isLoading) return;
    isLoading = true;
    errorMessage = null;
    notifyListeners();
    try {
      final recipes = await _service.fetchRecipes();
      _recipes
        ..clear()
        ..addAll(recipes);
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

  void selectTab(int index) {
    selectedTab = index;
    notifyListeners();
  }

  void openSearch() {
    searchVisible = true;
    selectedTab = 1;
    notifyListeners();
  }

  void browseCategory(String category) {
    selectedCategory = category;
    selectedTab = 1;
    notifyListeners();
  }

  void setQuickRecipes(bool value) {
    quickRecipesOnly = value;
    notifyListeners();
  }

  void markCooked(Recipe recipe) {
    _cookedIds.remove(recipe.id);
    _cookedIds.insert(0, recipe.id);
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
