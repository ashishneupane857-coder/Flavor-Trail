
import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../services/favorites_service.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({
    super.key,
    required this.mealId,
  });

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final MealApi _mealApi = MealApi();

  late Future<Meal?> _mealFuture;

  @override
  void initState() {
    super.initState();
    _mealFuture = _mealApi.fetchMealDetails(widget.mealId);
  }

  void _retryLoading() {
    setState(() {
      _mealFuture = _mealApi.fetchMealDetails(widget.mealId);
    });
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: const Color(0xFF42A5F5)),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: Color(0xFF246FA5),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Details'),
      ),
      body: FutureBuilder<Meal?>(
        future: _mealFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Unable to load recipe details.'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: _retryLoading,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final meal = snapshot.data;

          if (meal == null) {
            return const Center(
              child: Text('Recipe not found.'),
            );
          }

          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  meal.image,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const SizedBox(
                      height: 250,
                      child: Center(
                        child: Icon(Icons.restaurant, size: 60),
                      ),
                    );
                  },
                ),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Recipe name and favorite button
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              meal.name,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF246FA5),
                              ),
                            ),
                          ),

                          AnimatedBuilder(
                            animation: FavoritesService.instance,
                            builder: (context, child) {
                              final isFavorite =
                                  FavoritesService.instance
                                      .isFavorite(meal.id);

                              return IconButton(
                                tooltip: isFavorite
                                    ? 'Remove from Favorites'
                                    : 'Add to Favorites',
                                onPressed: () {
                                  FavoritesService.instance
                                      .toggleFavorite(meal);

                                  ScaffoldMessenger.of(context)
                                    ..hideCurrentSnackBar()
                                    ..showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          isFavorite
                                              ? 'Removed from Favorites'
                                              : 'Added to Favorites',
                                        ),
                                        duration:
                                            const Duration(seconds: 2),
                                      ),
                                    );
                                },
                                icon: Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFavorite
                                      ? Colors.red
                                      : Colors.blueGrey,
                                  size: 30,
                                ),
                              );
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Category information
                      Row(
                        children: [
                          const Icon(
                            Icons.category,
                            color: Color(0xFF64B5F6),
                          ),
                          const SizedBox(width: 8),
                          Text('Category: ${meal.category}'),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Area information
                      Row(
                        children: [
                          const Icon(
                            Icons.public,
                            color: Color(0xFF64B5F6),
                          ),
                          const SizedBox(width: 8),
                          Text('Area: ${meal.area}'),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // Ingredients section
                      _buildSectionTitle(
                        'Ingredients',
                        Icons.shopping_basket,
                      ),

                      const SizedBox(height: 12),

                      ...meal.ingredients.map(
                        (ingredient) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(
                                Icons.check_circle,
                                color: Color(0xFF64B5F6),
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  ingredient,
                                  style: const TextStyle(fontSize: 15),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Cooking instructions section
                      _buildSectionTitle(
                        'Cooking Instructions',
                        Icons.menu_book,
                      ),

                      const SizedBox(height: 12),

                      Text(
                        meal.instructions.isNotEmpty
                            ? meal.instructions
                            : 'No cooking instructions available.',
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.7,
                          color: Colors.black87,
                        ),
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
