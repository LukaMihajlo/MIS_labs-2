import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/meal_summary.dart';

class MealCardWidget extends StatelessWidget {
  final MealShortInfo meal;
  final VoidCallback onTap;

  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  const MealCardWidget({
    super.key,
    required this.meal,
    required this.onTap,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 2,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: CachedNetworkImage(
                imageUrl: meal.thumbnailUrl,
                fit: BoxFit.cover,
                placeholder: (c, _) =>
                const Center(child: CircularProgressIndicator()),
                errorWidget: (c, _, __) => const Icon(Icons.error),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                meal.name,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Positioned(
              top:4,
              right:4,
              child:IconButton(
                icon: Icon(
                  isFavorite ? Icons.favorite : Icons.favorite_border,
                  color:isFavorite ? Colors.pink :Colors.black54,
                ),
                onPressed: onToggleFavorite,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
