import 'package:untitled22/data/models/recipe/recipe_item_model.dart';
import '../../core/client.dart';
import '../../core/result.dart';

class RecipeRepository {
  RecipeRepository({required ApiClient client}) : _client = client;
  final ApiClient _client;

  List<RecipeItemModel> _recipes = [];

  Future<Result<List<RecipeItemModel>>> getAll() async {
    if (_recipes.isNotEmpty) return Result.ok(_recipes);

    var response = await _client.get<List>('/recipes/community/list?Order=created');

    return response.fold(
          (error) => Result.error(error),
          (value) {
        _recipes = value.map((x) => RecipeItemModel.fromJson(x)).toList();
        return Result.ok(_recipes);
      },
    );
  }
}

