import 'package:flutter/material.dart';

import '../data/recipes.dart';
import '../state/recipe_state.dart';

void showAddRecipeSheet(BuildContext context, RecipeState state) {
  final titleCtrl = TextEditingController();
  final timeCtrl = TextEditingController();
  final categoryCtrl = TextEditingController(text: 'Dinner');

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) => Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Add New Recipe',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: titleCtrl,
            decoration: const InputDecoration(
              labelText: 'Title',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: categoryCtrl,
            decoration: const InputDecoration(
              labelText: 'Category',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: timeCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Cooking Minutes',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () {
              final title = titleCtrl.text.trim();
              final category = categoryCtrl.text.trim();
              final mins = int.tryParse(timeCtrl.text.trim()) ?? 15;
              if (title.isEmpty) return;

              state.addRecipe(
                Recipe(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: title,
                  category: category.isEmpty ? 'Dinner' : category,
                  cookingMinutes: mins,
                  imageUrl: 'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?w=600',
                  ingredients: const ['Ingredient 1', 'Ingredient 2'],
                  steps: const ['Step 1', 'Step 2'],
                ),
              );
              Navigator.pop(context);
            },
            child: const Text('Save Recipe'),
          ),
        ],
      ),
    ),
  );
}
