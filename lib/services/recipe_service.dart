
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipe/core/network/api_service.dart';
import 'package:recipe/models/recipe.dart';

import '../core/network/api_exception.dart';

class RecipeService {

  RecipeService({ required ApiService apiService }) : _apiService = apiService;
  
  final ApiService _apiService;

  Future<List<Recipe>> fetchPopularRecipe() async {

    await Future.delayed( const Duration( seconds: 10));
    final payload =  await _apiService.get('/recipes' , queryParameters: {
      'limit' : '5',
      'sortBy' : 'rating',
      'order': 'desc'
    });

    if ( payload is! Map<String , dynamic> || payload['recipes'] is! List ) {
      throw const ApiException(
          message: 'Invalid recipe response',
          type: ApiErrorType.invalidResponse
      );
    }

    final recipes = payload['recipes'] as List;

    return recipes.map( (recipe ) => Recipe.fromJson( recipe)).toList();

  }
}