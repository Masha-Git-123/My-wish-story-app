import 'dart:convert';
import 'package:http/http.dart' as http;

class StorageService {
  static String baseUrl = "http://10.0.2.2:3000";

  static Future<void> saveStory(String story) async {
    await http.post(
      Uri.parse("$baseUrl/story/add"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"user_id": 1, "category": "Dream", "story": story}),
    );
  }

  static Future<List<String>> getStories() async {
    var response = await http.get(Uri.parse("$baseUrl/story/1"));

    List data = jsonDecode(response.body);

    return data.map<String>((item) => item["story"].toString()).toList();
  }
}
