import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';
import '../data/recipes.dart';
import '../state/recipe_state.dart';

class RecipeDetailScreen extends StatelessWidget {
  final String recipeId;
  final RecipeState state;

  const RecipeDetailScreen({
    super.key,
    required this.recipeId,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    final Recipe? recipe = state.getRecipeById(recipeId);

    if (recipe == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Not Found')),
        body: const Center(child: Text('Recipe not found.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(recipe.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () {
              Share.share(
                '${recipe.title} (${recipe.cookingMinutes} min)\nIngredients: ${recipe.ingredients.join(', ')}',
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: 'recipe-img-${recipe.id}',
              child: Image.network(
                recipe.imageUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (_, , _) => Container(
                  height: 250,
                  color: Colors.grey.shade300,
                  child: const Icon(Icons.restaurant, size: 64),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(label: Text(recipe.category)),
                      const SizedBox(width: 8),
                      Chip(label: Text('${recipe.cookingMinutes} min')),
                      const Spacer(),
                      ListenableBuilder(
                        listenable: state,
                        builder: (context, _) {
                          final isFav = state.isFavorite(recipe.id);
                          return IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_border,
                              color: isFav ? Colors.red : null,
                            ),
                            onPressed: () => state.toggleFavorite(recipe.id),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Ingredients',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  ...recipe.ingredients.map(
                    (ing) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          const Icon(Icons.check_circle_outline, size: 18),
                          const SizedBox(width: 8),
                          Expanded(child: Text(ing)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text('Steps', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  ...List.generate(
                    recipe.steps.length,
                    (i) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: 12,
                            child: Text(
                              '${i + 1}',
                              style: const TextStyle(fontSize: 12),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(child: Text(recipe.steps[i])),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}