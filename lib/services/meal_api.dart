
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  // 1. Fetch all recipe categories
  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body);
    final List<dynamic> categories = data['categories'] ?? [];

    return categories
        .map((json) => Category.fromJson(json))
        .toList();
  }

  // 2. Fetch meals by category
  Future<List<Meal>> fetchMealsByCategory(
      String category) async {
    final url = Uri.parse('$baseUrl/filter.php')
        .replace(queryParameters: {'c': category});

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body);
    final List<dynamic> meals = data['meals'] ?? [];

    return meals.map((json) => Meal.fromJson(json)).toList();
  }

  // 3. Fetch complete details of one meal
  Future<Meal?> fetchMealDetails(String mealId) async {
    final url = Uri.parse('$baseUrl/lookup.php')
        .replace(queryParameters: {'i': mealId});

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }

    final data = jsonDecode(response.body);
    final List<dynamic>? meals = data['meals'];

    if (meals == null || meals.isEmpty) {
      return null;
    }

    return Meal.fromJson(meals.first);
  }

  // 4. Search meals by name
  Future<List<Meal>> searchMeals(String name) async {
    final url = Uri.parse('$baseUrl/search.php')
        .replace(queryParameters: {'s': name});

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }

    final data = jsonDecode(response.body);
    final List<dynamic> meals = data['meals'] ?? [];

    return meals.map((json) => Meal.fromJson(json)).toList();
  }

  // 5. Fetch a random meal
  Future<Meal?> fetchRandomMeal() async {
    final url = Uri.parse('$baseUrl/random.php');

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load random meal');
    }

    final data = jsonDecode(response.body);
    final List<dynamic>? meals = data['meals'];

    if (meals == null || meals.isEmpty) {
      return null;
    }

    return Meal.fromJson(meals.first);
  }
}
