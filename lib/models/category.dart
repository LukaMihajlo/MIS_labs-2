class MealCategory {
  final String id;
  final String title;
  final String imageUrl;
  final String description;

  MealCategory({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.description,
  });

  factory MealCategory.fromJson(Map<String, dynamic> json) {
    return MealCategory(
      id: json['idCategory'] as String,
      title: json['strCategory'] as String,
      imageUrl: json['strCategoryThumb'] as String,
      description: json['strCategoryDescription'] as String,
    );
  }
}
