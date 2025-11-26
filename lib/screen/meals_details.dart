import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/meal_detail.dart';

class MealRecipeScreen extends StatelessWidget {
  final MealRecipe recipe;

  const MealRecipeScreen({super.key, required this.recipe});

  Future<void> _openYoutube(BuildContext context) async {
    if (recipe.youtubeUrl.isEmpty) return;
    final uri = Uri.tryParse(recipe.youtubeUrl);
    if (uri == null) return;

    final launched =
    await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open YouTube link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(recipe.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(recipe.imageUrl),
            const SizedBox(height: 12),
            Text(
              recipe.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('Category: ${recipe.category} • Area: ${recipe.originArea}'),
            const SizedBox(height: 8),

            // INGREDIENTS
            ExpansionTile(
              title: const Text('Ingredients'),
              children: recipe.ingredients.entries
                  .map(
                    (e) => ListTile(
                  dense: true,
                  title: Text(e.key),
                  trailing: Text(e.value),
                ),
              )
                  .toList(),
            ),

            // INSTRUCTIONS
            ExpansionTile(
              title: const Text('Instructions'),
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(recipe.instructions),
                ),
              ],
            ),

            const SizedBox(height: 12),

            if (recipe.youtubeUrl.isNotEmpty)
              Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.video_library),
                  label: const Text('Open YouTube'),
                  onPressed: () => _openYoutube(context),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
