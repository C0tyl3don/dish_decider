import 'dart:convert';
import 'package:http/http.dart' as http;
import 'mockup_data.dart' as mockup;
import '../models/recipe_model.dart';
class ApiService {
  static final String _apiKey = '891a2286458946d3a93bd43acd56b7f7';
  static final String baseUrl = 'https://api.spoonacular.com/recipes/complexSearch';

  static bool isLiveMode = true;
  
  static Future<List<RecipeModel>> testApp(List<String> ingredients) async {
    try { 
      if (!isLiveMode) {
        await Future.delayed(const Duration(milliseconds: 2000));
        List<RecipeModel> listOfRecipes= mockup.getMockupRecipes().map((item) => RecipeModel.fromJson(item)).toList();
        return listOfRecipes;
      }
      return testApiConnection(ingredients);
    } catch(e) {
      print("Error: $e");
      rethrow;
    }
  }

  static Future<List<RecipeModel>> testApiConnection(List<String> ingredientList) async {

    String ingredients = ingredientList.join(',');

    final String url = '$baseUrl?query=$ingredients&addRecipeInformation=true&sort=min-missing-ingredients&number=3&apiKey=$_apiKey';

    print("Sending request to: $url");

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        Map<String, dynamic> decodedData = jsonDecode(response.body);
        List<dynamic> data = decodedData["results"] ?? [];
        return data.map((item) => RecipeModel.fromJson(item)).toList();
      } else {
        print("Server Error: Status Code ${response.statusCode}");
        print("Response Body: ${response.body}");
        return [];
      }
    } catch(e) {
      print("Connection Error: $e");
      return [];
    }
  }
}
