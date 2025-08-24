import 'package:untitled22/data/models/user/user_model.dart';
import '../../core/client.dart';
import '../../core/result.dart';

class UserRepository {
  UserRepository({required ApiClient client}) : _client = client;
  final ApiClient _client;

  UserModel? _user;

  Future<Result<UserModel>> getUser() async {
    if (_user != null) return Result.ok(_user!);

    var response = await _client.get<Map<String, dynamic>>('/recipes/community/list?Order=created');

    return response.fold(
          (error) => Result.error(error),
          (value) {
        _user = UserModel.fromJson(value);
        return Result.ok(_user!);
      },
    );
  }
}
