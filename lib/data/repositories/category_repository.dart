// import 'package:untitled22/data/models/category/category_item_model.dart';
// import 'package:untitled22/data/models/recipe/recipe_item_model.dart';
// import '../../core/client.dart';
// import '../../core/result.dart';
//
// class CategoryRepository {
//   CategoryRepository({required ApiClient client}) : _client = client;
//   final ApiClient _client;
//
//   List<RecipeItemModel> _categories = [];
//
//   Future<Result<List<RecipeItemModel>>> getAll() async {
//     if (_categories.isNotEmpty) return Result.ok(_categories);
//
//     var response = await _client.get<List>('/recipes/community/list?Order=created');
//
//     return response.fold(
//           (error) => Result.error(error),
//           (value) {
//         _categories =
//             value.map((x) => RecipeItemModel.fromJson(x)).toList();
//         return Result.ok(_categories);
//       },
//     );
//   }
// }
