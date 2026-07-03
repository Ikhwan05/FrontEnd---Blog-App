import 'package:shared_preferences/shared_preferences.dart';

class ApiService {

  // Android Emulator
  static const String baseUrl = "http://10.129.100.89:8000/api";

  

  Future<Map<String,String>> headers() async{

    SharedPreferences pref =
        await SharedPreferences.getInstance();

    String token = pref.getString("token") ?? "";

    return{
      "Content-Type":"application/json",
      "Authorization":"Bearer $token"
    };
  }

}