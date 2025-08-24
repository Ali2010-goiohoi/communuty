// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:untitled22/data/models/category/category_item_model.dart';
// import 'package:untitled22/data/repositories/category_repository.dart';
//
// class  HomeViewModel extends ChangeNotifier{
//    final CategoryRepository _catRepo;
//
//    HomeViewModel({required CategoryRepository catRepo,}) : _catRepo = catRepo{
//      fetchCategories();
//    }
//
//
//    String? categoriesError;
//    bool isCategoriesLoading = true;
//    List<CategoryItemModel> categories = [];
//
//
//    Future<void> fetchCategories()async{
//      isCategoriesLoading =true;
//      notifyListeners();
//      var result = await _catRepo.getAll();
//
//      result.fold(
//          (error) => categoriesError = error.toString(),
//          (value) => categories = value,
//      );
//      isCategoriesLoading = false;
//      notifyListeners();
//    }
// }