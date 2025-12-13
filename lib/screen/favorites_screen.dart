import 'package:flutter/material.dart';
import '../service/favorites_service.dart';
import '../service/service.dart';
import '../widget/meal_card.dart';
import 'meals_details.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesService _favorites = FavoritesService.instance;
  final MealsApi _api = MealsApi();

  @override
  Widget build(BuildContext context) {
    final favs = _favorites.favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorite recipes'),
      ),
      body: favs.isEmpty
          ? const Center(child: Text('Немаш омилени рецепти уште.'))
          : GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // или 3 како ти се допаѓа
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
          childAspectRatio: 0.9,
        ),
        itemCount: favs.length,
        itemBuilder: (context, index) {
          final meal = favs[index];

          return MealCardWidget(
            meal: meal,
            isFavorite: true,
            onToggleFavorite: () {
              setState(() {
                _favorites.toggleFavorite(meal);
              });
            },
            onTap: () async {
              final recipe = await _api.getRecipeById(meal.id);
              if (!mounted) return;
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => MealRecipeScreen(recipe: recipe),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
