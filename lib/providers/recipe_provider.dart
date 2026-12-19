
import 'package:flutter/material.dart';
import 'package:recipe/models/recipe.dart';
import 'package:recipe/services/recipe_service.dart';

class RecipeProvider extends ChangeNotifier {

  RecipeProvider({ required RecipeService recipeService }) : _recipeService = recipeService;

  final RecipeService _recipeService;

  List<Recipe> _popular = [];

  List<Recipe> get popular => _popular;

  List<int> _favourites = [];
  List<int> get favourites => _favourites;

  bool isFavourite (int id) {
    print( favourites);
    return favourites.indexWhere( ( index) => index == id ) < 0 ? false : true;
  }

  void toggleFav ( int id ) {
    int index = favourites.indexWhere( ( index) => index == id );
    if ( index > -1 ) {
      _favourites.removeAt(index);
    } else {
      _favourites.add(id);
    }
    notifyListeners();
  }


  Future<void> loadPopularRecipe() async {
      final recipes =  await _recipeService.fetchPopularRecipe();
      _popular..clear()..addAll( recipes );
      notifyListeners();
  }
}