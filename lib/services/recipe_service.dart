
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipe/core/network/api_service.dart';
import 'package:recipe/models/recipe.dart';

class RecipeService {

  RecipeService({ required ApiService apiService }) : _apiService = apiService;
  
  final ApiService _apiService;
  
  static final _popularEndpoint = Uri.parse('https://dummyjson.com/recipes?limit=5&sortBy=rating&order=desc');

  Future<List<Recipe>> fetchPopularRecipe() async {

    final payload =  await _apiService.get('/recipes' , queryParameters: {
      'limit' : '5',
      'sortBy' : 'rating',
      'order': 'desc'
    });
    // final response = await _client.get(_popularEndpoint).timeout( const Duration( seconds: 20 ));
    // if( response.statusCode != 200 ) {
    //   throw Exception('Recipe service returned ${response.statusCode}');
    // }
    //
    // final payload = jsonDecode( response.body ) as Map<String, dynamic>;

    if ( payload is! Map<String , dynamic> || payload['recipes'] is! List ) {
      return [];
    }

    final recipes = payload['recipes'] as List;

    return recipes.map( (recipe ) => Recipe.fromJson( recipe)).toList();

  }
}