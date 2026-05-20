import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/recipe_provider.dart';

class RecipeResultsScreen extends StatelessWidget {
  const RecipeResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final recipeProvider = context.watch<RecipeProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("Matched Recipes")),
      body: _buildBody(recipeProvider)
    );
  }

  Widget _buildBody(RecipeProvider provider) {
    if ( provider.isLLoading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (provider.errorMsg != null) {
      return Center(
        child: Text(provider.errorMsg!)
      );
    }
    if (provider.recipes.isEmpty) {
      return const Center(child: Text("No recipes found. Try adding more ingredients!"));
    }
    return ListView.builder(
      itemCount: provider.recipes.length,
      itemBuilder: (context, index) {
        final recipe = provider.recipes[index];
        return ListTile(
          leading: recipe.imageUrl.isNotEmpty
          ? Image.network(recipe.imageUrl, width: 60, height: 60, fit: BoxFit.cover)
          : const Icon(Icons.fastfood, size: 40),
          title: Text(recipe.title),
          subtitle: Text("${recipe.instruction.length} steps found")
        );
      }
    );

  }
}
