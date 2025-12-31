import 'package:flutter/material.dart';
import '../models/recipe.dart';
import '../services/recipe_api.dart';

class RecipeProvider with ChangeNotifier {
  final RecipeApi _api = RecipeApi();

  List<Recipe> _recipes = [];
  List<Recipe> get recipes => _recipes;

  // Menyimpan ID resep yang difavoritkan
  final Set<int> _favoriteIds = {};

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchRecipes() async {
    _isLoading = true;
    notifyListeners();
    try {
      _recipes = await _api.getRecipes();
    } catch (e) {
      debugPrint("Error fetching recipes: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchRecipes(String query) async {
    _isLoading = true;
    notifyListeners();
    try {
      if (query.isEmpty) {
        await fetchRecipes();
      } else {
        _recipes = await _api.searchRecipes(query);
      }
    } catch (e) {
      debugPrint("Error searching recipes: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleFavorite(int recipeId) {
    if (_favoriteIds.contains(recipeId)) {
      _favoriteIds.remove(recipeId);
    } else {
      _favoriteIds.add(recipeId);
    }
    notifyListeners();
  }

  bool isFavorite(int recipeId) {
    return _favoriteIds.contains(recipeId);
  }

  List<Recipe> get favoriteRecipes {
    return _recipes
        .where((recipe) => _favoriteIds.contains(recipe.id))
        .toList();
  }
}
