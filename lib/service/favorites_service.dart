import '../models/meal_summary.dart';

class FavoritesService {
  FavoritesService._internal();
  static final FavoritesService instance = FavoritesService._internal();

  final List<MealShortInfo> _favorites=[];
  List<MealShortInfo> get favorites=>List.unmodifiable(_favorites);
  bool isFavorite(MealShortInfo meal){
    return _favorites.any((m)=>m.id==meal.id);
  }
  void toggleFavorite(MealShortInfo meal){
    final index=_favorites.indexWhere((m)=>m.id==meal.id);
    if(index==-1){
      _favorites.add(meal);
    } else{
      _favorites.removeAt(index);
    }
  }
}