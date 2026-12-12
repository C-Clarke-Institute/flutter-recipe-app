
import 'ingredient.dart';

class Recipe {

  const Recipe({
   required this.id,
   required this.name,
   required this.image,
   required this.ingredients,
   // required this.test,
   required this.instructions,

   required this.rating,
   required this.minutes,
   required this.servings,
   required this.mealTypes,
   this.difficulty = 'Easy',
   this.cuisine = '',
   this.prepMinutes = 0
  });

  final int id;
  final String name;
  final String image;
  final List<String> ingredients;
  final List<String> instructions;
  // final List<Ingredient> test;
  final double rating;
  final int minutes;
  final int servings;
  final List<String> mealTypes;
  final String difficulty, cuisine;
  final int prepMinutes;

  int get totalMinutes => minutes + prepMinutes;

  factory Recipe.fromJson( Map<String, dynamic> json) => Recipe(
    id: json['id'] as int,
    name: json['name'] as String,
    image: json['image'] as String,
    ingredients: List<String>.from( json['ingredients'] ?? const []),
    // test: ( json['ingredients'] as List).map( (item) => Ingredient.fromJson( item) ).toList(),
    instructions: List<String>.from( json['instructions'] ?? const []),
    rating: json['rating'] as double,
    minutes: (json['cockTimeMinutes'] as num? )?.toInt() ?? 30,
    servings: json['servings'] as int,
    mealTypes: List<String>.from( json['mealTypes'] ?? const []),
    difficulty: json['difficulty'] as String,
    cuisine: json['cuisine'] as String,
    prepMinutes: (json['prepMinutes'] as num? )?.toInt() ?? 0,
  );
}