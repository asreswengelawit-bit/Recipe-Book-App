import 'package:flutter/material.dart';

import '../state/recipe_state.dart';
import '../widgets/add_recipe_sheet.dart';
import '../widgets/recipe_card.dart';

class HomeScreen extends StatefulWidget {
  final RecipeState state;

  const HomeScreen({super.key, required this.state});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.state,
      builder: (context, _) {
        final all = widget.state.recipes;
        final categories = all.map((r) => r.category).toSet().toList();
        final filtered = _selectedCategory == null
            ? all
            : all.where((r) => r.category == _selectedCategory).toList();

        return Scaffold(
          appBar: AppBar(title: const Text('Recipes')),
          floatingActionButton: FloatingActionButton(
            onPressed: () => showAddRecipeSheet(context, widget.state),
            child: const Icon(Icons.add),
          ),
          body: Column(
            children: [
              SizedBox(
                height: 50,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: const Text('All'),
                        selected: _selectedCategory == null,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = null),
                      ),
                    ),
                    ...categories.map(
                      (cat) => Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(cat),
                          selected: _selectedCategory == cat,
                          onSelected: (_) =>
                              setState(() => _selectedCategory = cat),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.all(12),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 320,
                    mainAxisExtent: 220,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) =>
                      RecipeCard(recipe: filtered[index], state: widget.state),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
