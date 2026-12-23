import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../screens/home_screen.dart';
import '../screens/search_screen.dart';
import '../screens/favorites_screen.dart';
import '../screens/recipe_detail_screen.dart';
import '../state/recipe_state.dart';
import '../widgets/bottom_nav_bar.dart';

GoRouter createRouter(RecipeState state) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, navigationShell) {
          return Scaffold(
            body: navigationShell,
            bottomNavigationBar: BottomNavBar(navigationShell: navigationShell),
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                builder: (context, routeState) => HomeScreen(state: state),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/search',
                builder: (context, routeState) => SearchScreen(state: state),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/favorites',
                builder: (context, routeState) => FavoritesScreen(state: state),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/recipe/:id',
        builder: (context, routeState) {
          final id = routeState.pathParameters['id']!;
          return RecipeDetailScreen(recipeId: id, state: state);
        },
      ),
    ],
  );
}
