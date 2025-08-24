import 'package:untitled22/data/models/user/user_model.dart';

class RecipeItemModel {
  final int id;
  final String title;
  final String description;
  final String photo;
  final int timeRequired;
  final double rating;
  final int reviewsCount;
  final DateTime created;
  final UserModel user;

  RecipeItemModel({
    required this.id,
    required this.title,
    required this.description,
    required this.photo,
    required this.timeRequired,
    required this.rating,
    required this.reviewsCount,
    required this.created,
    required this.user,
  });

  factory RecipeItemModel.fromJson(Map<String, dynamic> json) {
    return RecipeItemModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      photo: json['photo'],
      timeRequired: json['timeRequired'],
      rating: (json['rating'] ?? 0).toDouble(),
      reviewsCount: json['reviewsCount'],
      created: DateTime.tryParse(json['created'] ?? '') ?? DateTime.now(),
      user: UserModel.fromJson(json['user'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'photo': photo,
      'timeRequired': timeRequired,
      'rating': rating,
      'reviewsCount': reviewsCount,
      'created': created.toIso8601String(),
      'user': user.toJson(),
    };
  }
}
