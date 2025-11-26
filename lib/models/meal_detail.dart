class MealRecipe {
  final String id;
  final String name;
  final String category;
  final String originArea;
  final String instructions;
  final String imageUrl;
  final String youtubeUrl;
  final Map<String, String> ingredients; // ingredient -> measure

  MealRecipe({
    required this.id,
    required this.name,
    required this.category,
    required this.originArea,
    required this.instructions,
    required this.imageUrl,
    required this.youtubeUrl,
    required this.ingredients,
  });

  factory MealRecipe.fromJson(Map<String, dynamic> json) {
    final Map<String, String> collectedIngredients = {};

    // TheMealDB uses strIngredient1..20 and strMeasure1..20
    for (int i = 1; i <= 20; i++) {
      final ing = json['strIngredient$i'];
      final measure = json['strMeasure$i'];

      if (ing != null && ing.toString().trim().isNotEmpty) {
        collectedIngredients[ing.toString()] = measure?.toString() ?? '';
      }
    }

    return MealRecipe(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      category: json['strCategory'] as String? ?? '',
      originArea: json['strArea'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? '',
      imageUrl: json['strMealThumb'] as String? ?? '',
      youtubeUrl: json['strYoutube'] as String? ?? '',
      ingredients: collectedIngredients,
    );
  }
}
