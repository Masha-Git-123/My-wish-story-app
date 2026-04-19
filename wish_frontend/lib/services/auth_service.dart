import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthService {
  static String baseUrl = "http://10.0.2.2:3000";

  static Future<bool> login(String email, String password) async {
    var response = await http.post(
      Uri.parse("$baseUrl/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    var data = jsonDecode(response.body);
    return data["success"];
  }

  static Future<bool> signup(String email, String password) async {
    var response = await http.post(
      Uri.parse("$baseUrl/auth/signup"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    var data = jsonDecode(response.body);
    return data["success"];
  }
}
