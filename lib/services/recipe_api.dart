import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/recipe.dart';
import 'supabase_service.dart';

class RecipeApi {
  final SupabaseClient _client = SupabaseService.client;

  Future<List<Recipe>> getRecipes() async {
    final response = await _client
        .from('recipes')
        .select()
        .order('created_at', ascending: false);

    final List<dynamic> data = response as List<dynamic>;
    return data.map((json) => Recipe.fromJson(json)).toList();
  }

  Future<List<Recipe>> searchRecipes(String query) async {
    final response = await _client
        .from('recipes')
        .select()
        .ilike('title', '%$query%')
        .order('created_at', ascending: false);

    final List<dynamic> data = response as List<dynamic>;
    return data.map((json) => Recipe.fromJson(json)).toList();
  }

  Future<void> toggleFavorite(int recipeId, bool isFavorite) async {}
}
