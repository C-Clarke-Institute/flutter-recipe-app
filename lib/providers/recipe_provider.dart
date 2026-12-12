
import 'package:flutter/material.dart';
import 'package:recipe/models/recipe.dart';
import 'package:recipe/services/recipe_service.dart';

class RecipeProvider extends ChangeNotifier {

  final RecipeService _service = RecipeService();

  List<Recipe> _popular = [
    Recipe(
        id: 1,
        name: 'Classic Margherita Pizza',
        image: 'https://cdn.dummyjson.com/recipe-images/1.webp',
        ingredients: [],
        instructions: [],
        rating: 4.6, minutes: 20, servings: 4, mealTypes: ['Dinner'],
        cuisine: 'Italy'
    ),
    Recipe(
        id: 2,
        name: 'Vegetarian Stri-Fry',
        image: 'https://cdn.dummyjson.com/recipe-images/2.webp',
        ingredients: [],
        instructions: [],
        rating: 4.7, minutes: 35, servings: 4, mealTypes: ['Lunch']
    )
  ];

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
      final recipes =  await _service.fetchPopularRecipe();
      _popular..clear()..addAll( recipes );
      notifyListeners();
  }
}