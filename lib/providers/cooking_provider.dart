import 'package:flutter/foundation.dart';
import '../models/recipe.dart';

class CookingProvider extends ChangeNotifier {
  CookingProvider(this.recipe);
  final Recipe recipe;
  int step = 0;
  final Set<int> checkedIngredients = {};
  bool get isLastStep => step >= recipe.instructions.length - 1;
  void next() {
    if (!isLastStep) {
      step++;
      notifyListeners();
    }
  }

  void previous() {
    if (step > 0) {
      step--;
      notifyListeners();
    }
  }

  void selectStep(int value) {
    step = value;
    notifyListeners();
  }

  void toggleIngredient(int index) {
    checkedIngredients.contains(index)
        ? checkedIngredients.remove(index)
        : checkedIngredients.add(index);
    notifyListeners();
  }
}
