
import 'package:flutter/material.dart';
import 'package:recipe/core/network/api_exception.dart';
import 'package:recipe/models/recipe.dart';
import 'package:recipe/services/recipe_service.dart';

class RecipeProvider extends ChangeNotifier {

  RecipeProvider({ required RecipeService recipeService }) : _recipeService = recipeService;

  final RecipeService _recipeService;

  List<Recipe> _popular = [];
  bool _isPopularLoading = false;
  String? _popularError;

  List<Recipe> get popular => _popular;

  bool get isPopularLoading => _isPopularLoading;
  String? get popularError => _popularError;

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

    if ( isPopularLoading ) return;

    _isPopularLoading = true;
    _popularError = null;
    notifyListeners();

    try {
      final recipes =  await _recipeService.fetchPopularRecipe();
      _popular..clear()..addAll( recipes );
    } on ApiException catch ( e ) {
      _popularError = e.message;
    } catch ( e ) {
      _popularError = 'Something went wrong.';
    } finally {
      _isPopularLoading = false;
      notifyListeners();
    }

  }
}