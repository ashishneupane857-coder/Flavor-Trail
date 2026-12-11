
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();

  static final FavoritesService instance = FavoritesService._();

  // Store favorite meals using their IDs.
  final Map<String, Meal> _favorites = {};

  static const String _storageKey = 'favorite_meals';

  // Get all favorite meals.
  List<Meal> get favorites => _favorites.values.toList();

  // Check whether a meal is already a favorite.
  bool isFavorite(String mealId) {
    return _favorites.containsKey(mealId);
  }

  // Load saved favorites from local storage.
  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString(_storageKey);

    if (savedData == null) return;

    try {
      final List<dynamic> decodedData = jsonDecode(savedData);

      _favorites.clear();

      for (final item in decodedData) {
        final meal = Meal.fromSavedJson(
          Map<String, dynamic>.from(item),
        );

        _favorites[meal.id] = meal;
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }
  }

  // Save favorites to local storage.
  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = jsonEncode(
      _favorites.values.map((meal) => meal.toJson()).toList(),
    );

    await prefs.setString(_storageKey, savedData);
  }

  // Add or remove a meal from favorites.
  void toggleFavorite(Meal meal) {
    if (isFavorite(meal.id)) {
      _favorites.remove(meal.id);
    } else {
      _favorites[meal.id] = meal;
    }

    notifyListeners();

    _saveFavorites();
  }
}
