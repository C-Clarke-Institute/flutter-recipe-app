
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:recipe/models/recipe.dart';

class RecipeService {

  RecipeService({ http.Client? client }) : _client = client ?? http.Client();
  
  final http.Client _client;
  
  static final _popularEndpoint = Uri.parse('https://dummyjson.com/recipes?limit=5&sortBy=rating&order=desc');

  Future<List<Recipe>> fetchPopularRecipe() async {

    final response = await _client.get(_popularEndpoint).timeout( const Duration( seconds: 20 ));
    if( response.statusCode != 200 ) {
      throw Exception('Recipe service returned ${response.statusCode}');
    }

    final payload = jsonDecode( response.body ) as Map<String, dynamic>;
    return (payload['recipes'] as List<dynamic>).map( (recipe ) => Recipe.fromJson( recipe)).toList();

  }
}