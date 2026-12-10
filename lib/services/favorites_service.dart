
import 'package:flutter/material.dart';

import '../models/meal.dart';

class FavoritesService extends ChangeNotifier {
  FavoritesService._();

  static final FavoritesService instance = FavoritesService._();

  // Store favorite meals using their IDs.
  final Map<String, Meal> _favorites = {};

  // Get all favorite meals.
  List<Meal> get favorites => _favorites.values.toList();

  // Check whether a meal is already a favorite.
  bool isFavorite(String mealId) {
    return _favorites.containsKey(mealId);
  }

  // Add or remove a meal from favorites.
  void toggleFavorite(Meal meal) {
    if (isFavorite(meal.id)) {
      _favorites.remove(meal.id);
    } else {
      _favorites[meal.id] = meal;
    }

    notifyListeners();
  }
}
