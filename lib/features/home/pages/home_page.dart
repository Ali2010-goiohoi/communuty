import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled22/core/utils/app_color.dart';
import 'package:untitled22/data/models/recipe/recipe_item_model.dart';
import '../managers/recipe_view_model.dart';
import '../managers/user_view_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final recipeVm = context.watch<RecipeViewModel>();
    final userVm = context.watch<UserViewModel>();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            size: 23,
            color: AppColors.redPinkMain,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        centerTitle: true,
        backgroundColor: AppColors.backgroungBeige,
        title: Text(
          "Community",
          style: TextStyle(
            color: AppColors.redPinkMain,
            fontSize: 23,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      backgroundColor: AppColors.backgroungBeige,

      body: recipeVm.isRecipesLoading
          ? const Center(child: CircularProgressIndicator())
          : GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: recipeVm.recipes.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 1, 
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
        ),
        itemBuilder: (context, index) {
          final RecipeItemModel recipe = recipeVm.recipes[index];

          return Container(
            decoration: BoxDecoration(
              color: AppColors.redPinkMain,
              borderRadius: BorderRadius.circular(16),
            ),
            clipBehavior: Clip.hardEdge,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundImage:
                        Image.network(recipe.user.profilePhoto).image,
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "@${recipe.user.username}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Text(
                            "2 years ago",
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.favorite_border,
                          color: Colors.pink),
                    ],
                  ),
                ),
                Expanded(
                  child: Image.network(
                    recipe.photo,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                Container(
                  width: double.infinity,
                  color: AppColors.redPinkMain,
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              recipe.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.star,
                              color: Colors.white, size: 16),
                          Text(
                            recipe.rating.toString(),
                            style:
                            const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        recipe.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Icon(Icons.timer,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            "${recipe.timeRequired} min",
                            style: const TextStyle(color: Colors.white),
                          ),
                          const SizedBox(width: 16),
                          const Icon(Icons.local_fire_department,
                              color: Colors.white, size: 16),
                          const SizedBox(width: 4),
                          Text(
                            recipe.created.toString(),
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),

      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(15),
        child: Container(
          height: 56,
          width: 280,
          margin: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFFFD5D69),
            borderRadius: BorderRadius.circular(33),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(Icons.messenger_outlined,
                  size: 30, color: Colors.white),
              Icon(Icons.home, size: 30, color: Colors.white),
              Icon(Icons.library_books, size: 30, color: Colors.white),
              Icon(Icons.man_2_sharp, size: 30, color: Colors.white),
            ],
          ),
        ),
      ),
    );
  }
}
