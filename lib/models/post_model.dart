import 'category.dart';

class PostModel{

  final int id;
  final String title;
  final String content;
  final Category category;

  PostModel({

    required this.id,
    required this.title,
    required this.content,
    required this.category,

  });

  factory PostModel.fromJson(Map<String,dynamic> json){

    return PostModel(

      id: json['id'],
      title: json['title'],
      content: json['content'],
      category: Category.fromJson(json['category']),

    );

  }

}