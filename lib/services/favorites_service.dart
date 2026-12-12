
import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();

  static final FavoritesService instance = FavoritesService._();

  final Map<String, Meal> _favorites = {};

  static const String _storageKey = 'favorite_meals';

  List<Meal> get favorites => _favorites.values.toList();

  bool isFavorite(String mealId) {
    return _favorites.containsKey(mealId);
  }

  Future<void> loadFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedData = prefs.getString(_storageKey);

      _favorites.clear();

      if (savedData != null) {
        final List<dynamic> decodedData = jsonDecode(savedData);

        for (final item in decodedData) {
          final meal = Meal.fromSavedJson(
            Map<String, dynamic>.from(item),
          );

          _favorites[meal.id] = meal;
        }
      }

      notifyListeners();
    } catch (e) {
      debugPrint('Error loading favorites: $e');
    }
  }

  Future<void> _saveFavorites() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final savedData = jsonEncode(
        _favorites.values.map((meal) => meal.toJson()).toList(),
      );

      final success = await prefs.setString(
        _storageKey,
        savedData,
      );

      if (!success) {
        debugPrint('Failed to save favorites.');
      }
    } catch (e) {
      debugPrint('Error saving favorites: $e');
    }
  }

  Future<void> toggleFavorite(Meal meal) async {
    if (isFavorite(meal.id)) {
      _favorites.remove(meal.id);
    } else {
      _favorites[meal.id] = meal;
    }

    notifyListeners();

    await _saveFavorites();
  }
}
