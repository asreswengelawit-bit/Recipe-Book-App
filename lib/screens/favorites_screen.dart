import 'package:flutter/material.dart';

import '../state/recipe_state.dart';
import '../widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  final RecipeState state;

  const FavoritesScreen({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: ListenableBuilder(
        listenable: state,
        builder: (context, _) {
          final favs = state.favoriteRecipes;
          if (favs.isEmpty) {
            return const Center(
              child: Text('No favorites yet. Tap the heart on a recipe!'),
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 320,
              mainAxisExtent: 220,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: favs.length,
            itemBuilder: (context, index) =>
                RecipeCard(recipe: favs[index], state: state),
          );
        },
      ),
    );
  }
}
