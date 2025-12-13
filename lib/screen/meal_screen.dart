import 'package:flutter/material.dart';
import '../models/meal_summary.dart';
import '../service/service.dart';
import '../widget/meal_card.dart';
import '../service/favorites_service.dart';
import '../widget/search.dart';
import 'meals_details.dart';

class MealsScreen extends StatefulWidget {
  final String categoryName;

  const MealsScreen({super.key, required this.categoryName});

  @override
  State<MealsScreen> createState() => _MealsScreenState();
}

class _MealsScreenState extends State<MealsScreen> {
  final MealsApi _api = MealsApi();
  final FavoritesService _favorites=FavoritesService.instance;

  late Future<List<MealShortInfo>> _mealsFuture;
  String _searchText = '';

  @override
  void initState() {
    super.initState();
    _mealsFuture = _api.loadMealsForCategory(widget.categoryName);
  }

  List<MealShortInfo> _applySearch(List<MealShortInfo> allMeals) {
    if (_searchText.isEmpty) return allMeals;
    final query = _searchText.toLowerCase();
    return allMeals
        .where((m) => m.name.toLowerCase().contains(query))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meals: ${widget.categoryName}'),
      ),
      body: Column(
        children: [
          SearchBarWidget(
            hintText: 'Search meals by name',
            onChanged: (value) {
              setState(() => _searchText = value);
            },
          ),
          Expanded(
            child: FutureBuilder<List<MealShortInfo>>(
              future: _mealsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text('Could not load meals: ${snapshot.error}'),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text('No meals for this category.'),
                  );
                }

                final filtered = _applySearch(snapshot.data!);

                if (filtered.isEmpty) {
                  return const Center(
                    child: Text('No meals match your search.'),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(8),
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.8,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final meal = filtered[index];
                    final isFav=_favorites.isFavorite(meal);

                    return MealCardWidget(
                      meal: meal,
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
                      isFavorite: isFav,
                      onToggleFavorite: (){
                        setState(() {
                          _favorites.toggleFavorite(meal);
                        });
                      },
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
