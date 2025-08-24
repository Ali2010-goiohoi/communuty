import 'package:flutter/foundation.dart';
import 'package:untitled22/data/models/recipe/recipe_item_model.dart';
import 'package:untitled22/data/repositories/recipe_repository.dart';

class RecipeViewModel extends ChangeNotifier {
  final RecipeRepository _recipeRepo;

  RecipeViewModel({required RecipeRepository recipeRepo})
      : _recipeRepo = recipeRepo {
    fetchRecipes();
  }

  String? recipesError;
  bool isRecipesLoading = true;
  List<RecipeItemModel> recipes = [];

  Future<void> fetchRecipes() async {
    isRecipesLoading = true;
    notifyListeners();

    final result = await _recipeRepo.getAll();

    result.fold(
          (error) => recipesError = error.toString(),
          (value) => recipes = value,
    );

    isRecipesLoading = false;
    notifyListeners();
  }
}
