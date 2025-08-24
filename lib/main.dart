import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled22/core/client.dart';
import 'package:untitled22/features/home/pages/home_page.dart';
import 'package:untitled22/data/repositories/user_repository.dart';
import 'package:untitled22/data/repositories/recipe_repository.dart';
import 'features/home/managers/recipe_view_model.dart';
import 'features/home/managers/user_view_model.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<ApiClient>(
          create: (_) => ApiClient(),
        ),
        ProxyProvider<ApiClient, UserRepository>(
          update: (_, client, __) => UserRepository(client: client),
        ),
        ProxyProvider<ApiClient, RecipeRepository>(
          update: (_, client, __) => RecipeRepository(client: client),
        ),
        ChangeNotifierProvider<UserViewModel>(
          create: (context) =>
              UserViewModel(userRepo: context.read<UserRepository>()),
        ),
        ChangeNotifierProvider<RecipeViewModel>(
          create: (context) =>
              RecipeViewModel(recipeRepo: context.read<RecipeRepository>()),
        ),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomePage(),
      ),
    );
  }
}
