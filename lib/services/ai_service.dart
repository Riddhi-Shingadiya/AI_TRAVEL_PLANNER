import 'dart:convert';
import 'package:http/http.dart' as http;

class AIService {
  static Future<String> generatePlan(
    String city,
    String days,
    String budget,
  ) async {
    final response = await http.post(
      Uri.parse("https://ai-travel-planner-pu9j.onrender.com/generate"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"city": city, "days": days, "budget": budget}),
    );
    print("STATUS: ${response.statusCode}");
    print("BODY: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["choices"] != null && data["choices"].isNotEmpty) {
        return data["choices"][0]["message"]["content"];
      } else {
        return "⚠️ No AI response received";
      }
    } else {
      return "⚠️ Server Error: ${response.body}";
    }
  }
}
