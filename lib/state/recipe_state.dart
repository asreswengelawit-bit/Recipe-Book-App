import 'package:flutter/foundation.dart';

import '../data/recipes.dart';

class RecipeState extends ChangeNotifier {
  final List<Recipe> _recipes = List.from(sampleRecipes);
  final Set<String> _favoriteIds = {};

  List<Recipe> get recipes => List.unmodifiable(_recipes);
  List<Recipe> get favoriteRecipes =>
      _recipes.where((r) => _favoriteIds.contains(r.id)).toList();

  bool isFavorite(String id) => _favoriteIds.contains(id);

  void toggleFavorite(String id) {
    if (_favoriteIds.contains(id)) {
      _favoriteIds.remove(id);
    } else {
      _favoriteIds.add(id);
    }
    notifyListeners();
  }

  void addRecipe(Recipe recipe) {
    _recipes.insert(0, recipe);
    notifyListeners();
  }

  Recipe? getRecipeById(String id) {
    try {
      return _recipes.firstWhere((r) => r.id == id);
    } catch (_) {
      return null;
    }
  }
}
