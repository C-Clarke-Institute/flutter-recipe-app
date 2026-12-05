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
      );
}
