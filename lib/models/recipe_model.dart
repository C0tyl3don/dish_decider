class RecipeModel {
    final String title;
    final int id;
    final String imageUrl;
    final List<String> ingredients;
    final List<String> instruction;
    final int missedIngredientsCount;

    RecipeModel({
        required this.title,
        required this.id,
        required this.imageUrl,
        required this.ingredients,
        required this.instruction,
        required this.missedIngredientsCount,
    });

    factory RecipeModel.fromJson(Map<String, dynamic> json) {
      final List<dynamic> analyzed = json['analyzedInstructions'] ?? [];
      List<String> parsedSteps = [];

      if (analyzed.isNotEmpty && analyzed[0] != null && analyzed[0]['steps'] != null) {
        final List<dynamic> stepList = analyzed[0]['steps'];
        parsedSteps = stepList.map((s) => s['step'].toString()).toList(); 
      } else {parsedSteps = ['No specific instructions provided by this recipe'];}

      List<String> parsedIngredients = [];

      if (json['missedIngredients'] != null) {
        final List<dynamic> missed = json['missedIngredients'];
        parsedIngredients.addAll(missed.map((i) => i['name'].toString()));
      }
      if (json['usedIngredients'] != null) {
        final List<dynamic> used = json['usedIngredients'];
        parsedIngredients.addAll(used.map((i) => i['name'].toString()));
      }

      return RecipeModel(
          title: json['title'] ?? 'Unkonwn Recipe',
          id: json['id'] ?? 0,
          imageUrl: json['image'] ?? '',
          ingredients: parsedIngredients,
          instruction: parsedSteps,
          missedIngredientsCount: json['missedIngredientCount'] ?? 0,
      );
  }
}