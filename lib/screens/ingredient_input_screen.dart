import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/recipe_provider.dart';
import 'recipe_result_screen.dart';

class IngredientInputScreen extends StatefulWidget {
  const IngredientInputScreen({super.key});

  @override
  State<IngredientInputScreen> createState() => _IngredientInputScreenState();
}

class _IngredientInputScreenState extends State<IngredientInputScreen> {
  final TextEditingController _controller =  TextEditingController();
  List<String> _ingredientList = [];

  void _addIngredient() {
    final ingredient = _controller.text.trim().toLowerCase();
    if (ingredient.isNotEmpty && !_ingredientList.contains(ingredient)) {
      setState(() {
        _ingredientList.add(ingredient);
      });
      _controller.clear();
    }
  }

  void _searchRecipes() {
    if (_ingredientList.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add at least one ingredient!'))
      );
      return;
    }

    Provider.of<RecipeProvider>(context, listen: false).fetchRecipes(_ingredientList);

    Navigator.push(context, MaterialPageRoute(builder: (context) => const RecipeResultsScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('The Pantry')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text("What ingredients do you have?"),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: "Enter Ingredient (e.g. apples, chicken)"
                    ),
                    onSubmitted: (_) => _addIngredient(),
                  ),
                ),

              ]
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _ingredientList.isEmpty
              ? const Center(child: Text("Your fridge is empty. Add items!"))
              : Wrap (
                spacing: 8.0,
                runSpacing: 4.0,
                children: _ingredientList.map((ingredient) {
                  return Chip(
                    label: Text(ingredient),
                    onDeleted: () {
                      setState(() {
                        _ingredientList.remove(ingredient);
                      });
                    }
                  );
                }).toList()
              )
            ),
            ElevatedButton(
              onPressed: _searchRecipes,
              child: Text('Find Recipes')
            )
          ])
      )
    );
  }
}