abstract final class AppAssets {
  static const kitchen = 'assets/backgrounds/warm_kitchen.jpg';
  static const foodHero = 'assets/branding/onboarding_food_hero.jpg';
  static const pasta = 'assets/recipes/creamy_garlic_pasta.jpg';
  static String icon(String name, {bool active = false}) =>
      'assets/icons/png/${name}_${active ? 'orange' : 'dark'}.png';

  static String? ingredient(String name) {
    final value = name.toLowerCase();
    for (final entry in const {
      'spaghetti': 'uncooked_spaghetti',
      'pasta': 'uncooked_spaghetti',
      'garlic': 'garlic',
      'parmesan': 'parmesan',
      'cheese': 'parmesan',
      'olive oil': 'olive_oil',
      'oil': 'olive_oil',
      'pepper': 'black_pepper',
      'parsley': 'fresh_parsley',
      'basil': 'basil',
      'tomato': 'tomato',
      'onion': 'onion',
      'butter': 'butter',
      'egg': 'eggs',
      'chili': 'chili',
    }.entries) {
      if (value.contains(entry.key)) {
        return 'assets/ingredients/${entry.value}.png';
      }
    }
    return null;
  }

  // The supplied step photographs depict pasta only. Other recipes keep their
  // own API photograph rather than showing unrelated cooking instructions.
  static String? cookingStep(String recipeName, String instruction) {
    if (!RegExp(
      r'pasta|spaghetti|alfredo|penne',
      caseSensitive: false,
    ).hasMatch(recipeName)) {
      return null;
    }
    final text = instruction.toLowerCase();
    if (text.contains('boil') || text.contains('cook the pasta')) {
      return 'assets/steps/01_boil_spaghetti.jpg';
    }
    if (text.contains('sauce') || text.contains('sauté')) {
      return 'assets/steps/02_make_sauce.jpg';
    }
    if (text.contains('toss') || text.contains('mix')) {
      return 'assets/steps/03_toss_pasta.jpg';
    }
    if (text.contains('serve')) return 'assets/steps/04_serve_pasta.jpg';
    return null;
  }
}
