import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';

class AuthRepository{

  final ApiService api = ApiService();

 Future<bool> login(String email, String password) async {

  try {

    final response = await http.post(

      Uri.parse("${ApiService.baseUrl}/login"),

      headers: {
        "Content-Type": "application/json",
      },

      body: jsonEncode({

        "email": email,
        "password": password,

      }),

    );

    print("========== LOGIN ==========");
    print("STATUS : ${response.statusCode}");
    print("BODY   : ${response.body}");
    print("===========================");

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      SharedPreferences pref =
          await SharedPreferences.getInstance();

      await pref.setString(
        "token",
        data["token"],
      );

      return true;

    }

    return false;

  } catch (e) {

    print("LOGIN ERROR : $e");

    return false;

  }

}

  Future<bool> register(
    String name,
    String email,
    String password,
  ) async {

    try {

      final response = await http.post(

        Uri.parse("${ApiService.baseUrl}/register"),

        headers: {
          "Content-Type": "application/json",
        },

        body: jsonEncode({

          "name": name,
          "email": email,
          "password": password,

        }),

      );

      print(response.body);

      return response.statusCode == 200;

    } catch (e) {

      print(e);

      return false;

    }
  }

  Future<void> logout() async {

    final response = await http.post(

      Uri.parse("${ApiService.baseUrl}/logout"),

      headers: await api.headers(),

    );

    print(response.body);

    SharedPreferences pref =
        await SharedPreferences.getInstance();

    await pref.remove("token");

  }

  
}