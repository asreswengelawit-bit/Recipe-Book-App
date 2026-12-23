class Recipe {
  final String id;
  final String title;
  final String category;
  final int cookingMinutes;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> steps;

  const Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.cookingMinutes,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
  });
}

final List<Recipe> sampleRecipes = [
  const Recipe(
    id: '1',
    title: 'Classic Pancakes',
    category: 'Breakfast',
    cookingMinutes: 20,
    imageUrl: 'https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=600',
    ingredients: ['1 cup flour', '2 eggs', '1 cup milk', '2 tbsp sugar', '1 tsp baking powder'],
    steps: ['Mix dry ingredients.', 'Whisk in eggs and milk.', 'Cook on a hot griddle until golden.', 'Serve warm with syrup.'],
  ),
  const Recipe(
    id: '2',
    title: 'Chicken Stir Fry',
    category: 'Dinner',
    cookingMinutes: 30,
    imageUrl: 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=600',
    ingredients: ['500g chicken breast', '2 cups mixed vegetables', '3 tbsp soy sauce', '2 cloves garlic', '1 tbsp ginger'],
    steps: ['Slice chicken and cook in a wok.', 'Add garlic and ginger.', 'Toss in vegetables and soy sauce.', 'Stir fry for 5 minutes.'],
  ),
  const Recipe(
    id: '3',
    title: 'Avocado Toast',
    category: 'Breakfast',
    cookingMinutes: 10,
    imageUrl: 'https://images.unsplash.com/photo-1541519227354-08fa5d50c44d?w=600',
    ingredients: ['2 slices sourdough bread', '1 ripe avocado', 'Salt and pepper', 'Chili flakes'],
    steps: ['Toast the bread.', 'Mash avocado with salt and pepper.', 'Spread on toast and top with chili flakes.'],
  ),
  const Recipe(
    id: '4',
    title: 'Spaghetti Carbonara',
    category: 'Dinner',
    cookingMinutes: 25,
    imageUrl: 'https://images.unsplash.com/photo-1612874742237-6526221588e3?w=600',
    ingredients: ['200g spaghetti', '100g pancetta', '2 eggs', '50g parmesan', 'Black pepper'],
    steps: ['Cook pasta al dente.', 'Fry pancetta until crispy.', 'Mix eggs and cheese.', 'Combine everything off heat.'],
  ),
  const Recipe(
    id: '5',
    title: 'Greek Salad',
    category: 'Lunch',
    cookingMinutes: 15,
    imageUrl: 'https://images.unsplash.com/photo-1540420773420-3366772f4999?w=600',
    ingredients: ['Cucumber', 'Tomatoes', 'Feta cheese', 'Olives', 'Olive oil'],
    steps: ['Chop vegetables.', 'Add feta and olives.', 'Drizzle olive oil and toss.'],
  ),
  const Recipe(
    id: '6',
    title: 'Chocolate Brownies',
    category: 'Dessert',
    cookingMinutes: 40,
    imageUrl: 'https://images.unsplash.com/photo-1606313564200-e75d5e30476c?w=600',
    ingredients: ['200g dark chocolate', '150g butter', '200g sugar', '3 eggs', '100g flour'],
    steps: ['Melt chocolate and butter.', 'Whisk in sugar and eggs.', 'Fold in flour.', 'Bake at 180°C for 25 minutes.'],
  ),
  const Recipe(
    id: '7',
    title: 'Tomato Soup',
    category: 'Lunch',
    cookingMinutes: 35,
    imageUrl: 'https://images.unsplash.com/photo-1547592166-23ac45744acd?w=600',
    ingredients: ['1kg tomatoes', '1 onion', '2 cups broth', 'Basil', 'Cream'],
    steps: ['Roast tomatoes and onion.', 'Blend with broth.', 'Simmer and add cream.'],
  ),
  const Recipe(
    id: '8',
    title: 'Banana Smoothie',
    category: 'Breakfast',
    cookingMinutes: 5,
    imageUrl: 'https://images.unsplash.com/photo-1553530666-ba11a7da3888?w=600',
    ingredients: ['2 bananas', '1 cup milk', '1 tbsp honey', 'Ice cubes'],
    steps: ['Add all ingredients to a blender.', 'Blend until smooth.', 'Serve cold.'],
  ),
  const Recipe(
    id: '9',
    title: 'Beef Tacos',
    category: 'Dinner',
    cookingMinutes: 30,
    imageUrl: 'https://images.unsplash.com/photo-1551504734-5ee1c4a1479b?w=600',