import 'package:flutter/foundation.dart';
import 'package:untitled22/data/models/user/user_model.dart';
import 'package:untitled22/data/repositories/user_repository.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepository _userRepo;

  UserViewModel({required UserRepository userRepo}) : _userRepo = userRepo {
    fetchUser();
  }

  String? userError;
  bool isUserLoading = true;
  UserModel? user;

  Future<void> fetchUser() async {
    isUserLoading = true;
    notifyListeners();

    final result = await _userRepo.getUser();

    result.fold(
          (error) => userError = error.toString(),
          (value) => user = value,
    );

    isUserLoading = false;
    notifyListeners();
  }
}
