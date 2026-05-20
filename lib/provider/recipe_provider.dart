import 'package:flutter/material.dart';
import '../models/recipe_model.dart';
import '../services/api_service.dart';

class RecipeProvider extends ChangeNotifier {
  List<RecipeModel> _recipes = [];
  bool _isLoading = false;
  String? _errorMsg;

  List<RecipeModel> get recipes => _recipes;
  bool get isLLoading => _isLoading;
  String? get errorMsg => _errorMsg;

  Future<void> fetchRecipes(List<String> ingredients) async {
    _isLoading = true;
    notifyListeners();

    try {
      _recipes = await ApiService.testApp(ingredients);
      _isLoading = false;

    } catch(e) {
      _isLoading = false;
      _errorMsg = "Failed to load recipes due to $e";
    }
    finally {notifyListeners();}
  }
}