import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/recipe.dart';

class RecipeService {
  RecipeService({http.Client? client}) : _client = client ?? http.Client();

  static final _endpoint = Uri.parse('https://dummyjson.com/recipes?limit=0');
  final http.Client _client;

  Future<List<Recipe>> fetchRecipes() async {
    final response = await _client
        .get(_endpoint)
        .timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw Exception('Recipe service returned ${response.statusCode}');
    }
    final payload = jsonDecode(response.body) as Map<String, dynamic>;
    return (payload['recipes'] as List<dynamic>)
        .map((item) => Recipe.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
