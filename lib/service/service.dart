import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal_summary.dart';
import '../models/meal_detail.dart';

class MealsApi {
  static const String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<List<MealCategory>> loadCategories() async {
    final uri = Uri.parse('$_baseUrl/categories.php');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Could not load categories');
    }

    final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (jsonBody['categories'] as List).cast<Map<String, dynamic>>();
    return list.map((c) => MealCategory.fromJson(c)).toList();
  }

  Future<List<MealShortInfo>> loadMealsForCategory(String categoryName) async {
    final uri = Uri.parse('$_baseUrl/filter.php?c=$categoryName');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Could not load meals for category');
    }

    final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (jsonBody['meals'] as List).cast<Map<String, dynamic>>();
    return list.map((m) => MealShortInfo.fromJson(m)).toList();
  }

  Future<List<MealShortInfo>> searchMealsByName(String query) async {
    final uri = Uri.parse('$_baseUrl/search.php?s=$query');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Meal search failed');
    }

    final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
    final meals = jsonBody['meals'];
    if (meals == null) return [];

    final list = (meals as List).cast<Map<String, dynamic>>();
    return list.map((m) => MealShortInfo.fromJson(m)).toList();
  }

  Future<MealRecipe> getRecipeById(String id) async {
    final uri = Uri.parse('$_baseUrl/lookup.php?i=$id');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Could not load recipe');
    }

    final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (jsonBody['meals'] as List).cast<Map<String, dynamic>>();
    return MealRecipe.fromJson(list.first);
  }

  Future<MealRecipe> getRandomRecipe() async {
    final uri = Uri.parse('$_baseUrl/random.php');
    final response = await http.get(uri);

    if (response.statusCode != 200) {
      throw Exception('Could not load random recipe');
    }

    final jsonBody = jsonDecode(response.body) as Map<String, dynamic>;
    final list = (jsonBody['meals'] as List).cast<Map<String, dynamic>>();
    return MealRecipe.fromJson(list.first);
  }
}
