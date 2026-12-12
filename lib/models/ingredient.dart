
class Ingredient {

  const Ingredient({
   required this.name,
   required this.quantity
  });

  final String name;
  final int quantity;

  factory Ingredient.fromJson( Map<String, dynamic> json) => Ingredient(
      name: json['name'] as String,
      quantity: json['quantity'] as int
  );
}