
import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    as flutter_localizations;

import 'package:flutter_application_1/models/category.dart';
import 'package:flutter_application_1/models/meal.dart';
import 'package:flutter_application_1/services/meal_api.dart';
import 'package:flutter_application_1/services/favorites_service.dart';

import 'package:flutter_application_1/screens/search_screen.dart';
import 'package:flutter_application_1/screens/favorites_screen.dart';
import 'package:flutter_application_1/screens/meal_list_screen.dart';
import 'package:flutter_application_1/screens/meal_detail_screen.dart';
import 'package:flutter_application_1/screens/about_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load saved favorites before starting the app.
  await FavoritesService.instance.loadFavorites();

  runApp(const FlavorTrailApp());
}

class FlavorTrailApp extends StatelessWidget {
  const FlavorTrailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FlavorTrail',

      // Localization support.
      localizationsDelegates: const [
        flutter_localizations.GlobalMaterialLocalizations.delegate,
        flutter_localizations.GlobalWidgetsLocalizations.delegate,
        flutter_localizations.GlobalCupertinoLocalizations.delegate,
      ],

      supportedLocales: const [
        Locale('en'),
      ],

      // Sky-blue theme.
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4FAFF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF64B5F6),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFE3F2FD),
          foregroundColor: Color(0xFF246FA5),
          centerTitle: false,
        ),
      ),

      home: const MainNavigationScreen(),
    );
  }
}

// Main screen with bottom navigation.
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  // All three main screens.
  final List<Widget> _screens = const [
    WelcomeScreen(),
    SearchScreen(),
    FavoritesScreen(),
  ];

  // Update the selected tab.
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),

      // Bottom navigation bar.
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        backgroundColor: const Color(0xFFE3F2FD),
        indicatorColor: const Color(0xFFBBDEFB),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}

// Home screen showing recipe categories.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  final MealApi _mealApi = MealApi();

  late Future<List<Category>> _categoriesFuture;

  bool _isLoadingRandomMeal = false;

  @override
  void initState() {
    super.initState();
    _categoriesFuture = _mealApi.fetchCategories();
  }

  // Retry loading categories.
  void _retryLoading() {
    setState(() {
      _categoriesFuture = _mealApi.fetchCategories();
    });
  }

  // Fetch and open a random meal.
  Future<void> _surpriseMe() async {
    setState(() {
      _isLoadingRandomMeal = true;
    });

    try {
      final Meal? randomMeal = await _mealApi.fetchRandomMeal();

      if (!mounted) return;

      if (randomMeal == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No random meal found. Please try again.'),
          ),
        );
        return;
      }

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => MealDetailScreen(
            mealId: randomMeal.id,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to load a random meal. Try again.'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingRandomMeal = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'FlavorTrail',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),

        // Open the About screen.
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'About FlavorTrail',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const AboutScreen(),
                ),
              );
            },
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Discover Delicious Recipes',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2878B8),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Explore categories and find your next favorite meal.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 16),

                // Random meal button.
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _isLoadingRandomMeal
                        ? null
                        : _surpriseMe,
                    icon: _isLoadingRandomMeal
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(Icons.shuffle),
                    label: Text(
                      _isLoadingRandomMeal
                          ? 'Finding a recipe...'
                          : 'Surprise Me!',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF64B5F6),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: FutureBuilder<List<Category>>(
              future: _categoriesFuture,
              builder: (context, snapshot) {

                // Loading state.
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                // Error state.
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Unable to load categories.',
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _retryLoading,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                // Successfully loaded categories.
                final categories = snapshot.data ?? [];

                if (categories.isEmpty) {
                  return const Center(
                    child: Text('No categories found.'),
                  );
                }

                // Display categories in a grid.
                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: categories.length,   
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    final category = categories[index];

                    return Card(
                      clipBehavior: Clip.antiAlias,
                      elevation: 3,
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MealListScreen(
                                categoryName: category.name,
                              ),
                            ),
                          );
                        },
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: Image.network(
                                category.image,
                                fit: BoxFit.cover,
                                errorBuilder:
                                    (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.restaurant,
                                    size: 50,
                                    color: Colors.blue,
                                  );
                                },
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(12),
                              child: Text(
                                category.name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
