class MealShortInfo {
  final String id;
  final String name;
  final String thumbnailUrl;

  MealShortInfo({
    required this.id,
    required this.name,
    required this.thumbnailUrl,
  });

  factory MealShortInfo.fromJson(Map<String, dynamic> json) {
    return MealShortInfo(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      thumbnailUrl: json['strMealThumb'] as String,
    );
  }
}
