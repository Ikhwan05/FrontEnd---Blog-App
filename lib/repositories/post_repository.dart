import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/post_model.dart';
import '../services/api_service.dart';

class PostRepository {
  Future<List<PostModel>> getPosts() async {
    final api = ApiService();

    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}/posts"),
      headers: await api.headers(),
    );

    if (response.statusCode == 200) {
      final body = jsonDecode(response.body);

      List data = body["data"];

      return data.map((e) => PostModel.fromJson(e)).toList();
    }

    throw Exception("Gagal mengambil data");
  }

  Future<bool> addPost({
    required int categoryId,
    required String title,
    required String content,
  }) async {

    final api = ApiService();

    final response = await http.post(
      Uri.parse("${ApiService.baseUrl}/posts"),
      headers: await api.headers(),
      body: jsonEncode({
        "category_id": categoryId,
        "title": title,
        "content": content,
      }),
    );

    return response.statusCode == 201;
  }

  Future<bool> updatePost({
    required int id,
    required int categoryId,
    required String title,
    required String content,
  }) async {
    final api = ApiService();

    final response = await http.put(
      Uri.parse("${ApiService.baseUrl}/posts/$id"),
      headers: await api.headers(),
      body: jsonEncode({
        "category_id": categoryId,
        "title": title,
        "content": content,
      }),
    );

    return response.statusCode == 200;
  }

  Future<bool> deletePost(int id) async {

    final api = ApiService();

    final response = await http.delete(
      Uri.parse("${ApiService.baseUrl}/posts/$id"),
      headers: await api.headers(),
    );

    return response.statusCode == 200;
  }

  
}