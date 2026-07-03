import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../services/api_service.dart';

class CategoryRepository {
  final ApiService api = ApiService();

  Future<List<Category>> getCategories() async {
    final response = await http.get(
      Uri.parse("${ApiService.baseUrl}/categories"),
      headers: await api.headers(),
    );

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);

      final List data = json["data"];

      return data.map((e) => Category.fromJson(e)).toList();
    }

    throw Exception("Gagal mengambil kategori");
  }

  Future<bool> addCategory(String name) async {
    final response = await http.post(
      Uri.parse("${ApiService.baseUrl}/categories"),
      headers: await api.headers(),
      body: jsonEncode({
        "name": name,
      }),
    );

    return response.statusCode == 201;
  }

  Future<bool> updateCategory(
    int id,
    String name,
  ) async {
    final response = await http.put(
      Uri.parse("${ApiService.baseUrl}/categories/$id"),
      headers: await api.headers(),
      body: jsonEncode({
        "name": name,
      }),
    );

    return response.statusCode == 200;
  }

  Future<bool> deleteCategory(int id) async {
    final response = await http.delete(
      Uri.parse("${ApiService.baseUrl}/categories/$id"),
      headers: await api.headers(),
    );

    return response.statusCode == 200;
  }
}