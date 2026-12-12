# 🍽️ FlavorTrail

### Discover. Cook. Enjoy.

FlavorTrail is a Flutter-based recipe discovery application that helps users explore meals from different categories, search for recipes, view cooking instructions, and save their favorite meals.

## 👨‍💻 Developer Information

- **Name:** Neupane Ashish
- **Student ID:** 2024891013
- **University:** Kyungsung University
- **Course:** Mobile App Design
- **Semester:** 2026-2

## ✨ Features

- **Home Screen:** Browse recipes by category.
- **Meal Details:** View meal images, names, categories, areas, ingredients, measurements, and cooking instructions.
- **Search:** Search for meals by name.
- **Favorites:** Add and remove favorite recipes.
- **Persistent Favorites:** Favorite recipes remain saved after restarting the application.
- **Bottom Navigation:** Navigate between Home, Search, and Favorites.
- **Surprise Me:** Discover a random meal.
- **About Screen:** View application and developer information.
- **Loading and Error Handling:** Display loading indicators, error messages, and retry options.

## 🛠️ Technologies Used

- Flutter
- Dart
- HTTP package
- Shared Preferences
- Flutter Material UI
- TheMealDB API

## 🌐 API

FlavorTrail uses TheMealDB API to retrieve recipe information.

API URL: https://www.themealdb.com/api/json/v1/1

## 📱 Screenshots

Add your actual application screenshots to the `screenshots` folder.

| Home Screen | Search Screen |
|---|---|
| ![Home](screenshots/home.png) | ![Search](screenshots/search.png) |

| Meal Details | Favorites |
|---|---|
| ![Meal Details](screenshots/details.png) | ![Favorites](screenshots/favorites.png) |

## 🚀 How to Run the Project

1. Clone the repository:

   ```bash
   git clone https://github.com/ashishneupane857-coder/Flavor-Trail.git
   ```

2. Open the project folder:

   ```bash
   cd Flavor-Trail
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application:

   ```bash
   flutter run
   ```

## 📦 Development Environment

- **Flutter:** 3.50.2 (Stable)
- **Dart:** 3.14.2

## 🌟 Additional Feature

**Random Meal Discovery:** Users can select the "Surprise Me!" button to retrieve and explore a random recipe using TheMealDB random meal endpoint.

## 📚 Data Source

Recipe information is provided by [TheMealDB](https://www.themealdb.com/).