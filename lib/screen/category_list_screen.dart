import 'package:flutter/material.dart';
import '../models/category.dart';
import '../service/service.dart';
import '../widget/category_card.dart';
import '../widget/search.dart';
import 'meal_screen.dart';
import 'meals_details.dart';
import 'favorites_screen.dart';
class CategoryListScreen extends StatefulWidget {
  const CategoryListScreen({super.key});

  @override
  State<CategoryListScreen> createState() => _CategoryListScreenState();
}

class _CategoryListScreenState extends State<CategoryListScreen> {
  final MealsApi _api = MealsApi();
  List<MealCategory> _allCategories = [];
  List<MealCategory> _visibleCategories = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    try {
      final categories = await _api.loadCategories();
      setState(() {
        _allCategories = categories;
        _visibleCategories = categories;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error while loading categories: $e')),
      );
    }
  }

  void _filterCategories(String query) {
    setState(() {
      if (query.isEmpty) {
        _visibleCategories = _allCategories;
      } else {
        final lower = query.toLowerCase();
        _visibleCategories = _allCategories
            .where((c) => c.title.toLowerCase().contains(lower))
            .toList();
      }
    });
  }

  Future<void> _openRandomRecipe() async {
    final recipe = await _api.getRandomRecipe();
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MealRecipeScreen(recipe: recipe),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.add_box),
          tooltip: 'Random recipe',
          onPressed: _openRandomRecipe,
        ),
        title: const Text('Meal Categories'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            tooltip: 'Favorite recipes',
            onPressed: (){
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) =>const FavoritesScreen(),
                ),
              );
            },
          )
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          SearchBarWidget(
            hintText: 'Search categories...',
            onChanged: _filterCategories,
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(8),
              gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 6,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 1.1,
              ),
              itemCount: _visibleCategories.length,
              itemBuilder: (context, index) {
                final cat = _visibleCategories[index];
                return CategoryCardWidget(
                  category: cat,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MealsScreen(
                          categoryName: cat.title,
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
