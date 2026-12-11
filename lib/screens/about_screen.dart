
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'About FlavorTrail',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Column(
            children: [
              const SizedBox(height: 20),

              CircleAvatar(
                radius: 65,
                backgroundImage: const AssetImage(
                  'assets/images/profile.jpg',
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'Neupane Ashish',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Student ID: 2024891013',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 30),

              const Text(
                'FlavorTrail',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF246FA5),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Discover. Cook. Enjoy.',
                style: TextStyle(
                  fontSize: 16,
                  fontStyle: FontStyle.italic,
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'FlavorTrail helps you discover delicious recipes '
                'from around the world. Explore meal categories, '
                'search for recipes, view cooking instructions, '
                'and save your favorite meals.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, height: 1.6),
              ),

              const SizedBox(height: 25),

              const Divider(),

              const SizedBox(height: 10),

              const Text(
                'Recipe Data Source',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'TheMealDB API',
                style: TextStyle(fontSize: 16),
              ),

              const SizedBox(height: 20),

              const Text(
                'Developed as a Mobile App Design course project.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
