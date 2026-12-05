class Recipe {
  const Recipe({
    required this.id,
    required this.name,
    required this.image,
    required this.ingredients,
    required this.instructions,
    required this.rating,
    required this.minutes,
    required this.servings,
    required this.mealType,
    this.difficulty = 'Easy',
    this.cuisine = '',
    this.prepMinutes = 0,
  });

  final int id;
  final String name;
  final String image;
  final List<String> ingredients;
  final List<String> instructions;
  final double rating;
  final int minutes;
  final int servings;
  final List<String> mealType;
  final String difficulty, cuisine;
  final int prepMinutes;
  int get totalMinutes => minutes + prepMinutes;
  String get description =>
      '${cuisine.isEmpty ? 'Homestyle' : cuisine} cooking with ${ingredients.take(3).join(', ').toLowerCase()}. Makes $servings servings.';

  factory Recipe.fromJson(Map<String, dynamic> json) => Recipe(
    id: json['id'] as int,
    name: json['name'] as String,
    image: json['image'] as String,
    ingredients: List<String>.from(json['ingredients'] ?? const []),
    instructions: List<String>.from(json['instructions'] ?? const []),
    rating: (json['rating'] as num?)?.toDouble() ?? 4.5,
    minutes: (json['cookTimeMinutes'] as num?)?.toInt() ?? 30,
    servings: (json['servings'] as num?)?.toInt() ?? 2,
    mealType: List<String>.from(json['mealType'] ?? const []),
    difficulty: json['difficulty'] as String? ?? 'Easy',
    cuisine: json['cuisine'] as String? ?? '',
    prepMinutes: (json['prepTimeMinutes'] as num?)?.toInt() ?? 0,
  );
}
