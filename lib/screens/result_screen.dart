import 'package:flutter/material.dart';

class ResultScreen extends StatefulWidget {
  final String result;

  const ResultScreen({super.key, required this.result});

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  int selectedDay = 0;
  List<Map<String, String>> days = [];

  @override
  void initState() {
    super.initState();
    days = parseDays(widget.result);
  }

  List<Map<String, String>> parseDays(String text) {
    text = text.replaceAll("**", "");

    List<Map<String, String>> result = [];
    List<String> parts = text.split(RegExp(r'Day \d+:'));

    for (int i = 1; i < parts.length; i++) {
      String part = parts[i];

      result.add({
        "day": "Day $i",
        "morning": _extract(part, "Morning:"),
        "afternoon": _extract(part, "Afternoon:"),
        "evening": _extract(part, "Evening:"),
        "food": _extract(part, "Food:"),
        "tips": _extract(part, "Tips:"),
      });
    }

    return result;
  }

  String _extract(String text, String key) {
    final regex = RegExp(
      '$key\\s*([\\s\\S]*?)(?=Morning:|Afternoon:|Evening:|Food:|Tips:|Day \\d+:|\$)',
      caseSensitive: false,
    );

    final match = regex.firstMatch(text);
    return match != null ? match.group(1)!.trim() : "Not available";
  }

  @override
  Widget build(BuildContext context) {
    if (days.isEmpty) {
      return const Scaffold(
        body: Center(child: Text("No data")),
      );
    }

    final day = days[selectedDay];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Your Trip ✈️"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),

      body: Column(
        children: [

          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: days.length,
              itemBuilder: (context, index) {
                bool isSelected = selectedDay == index;

                return GestureDetector(
                  onTap: () {
                    setState(() => selectedDay = index);
                  },
                  child: Container(
                    margin: const EdgeInsets.all(8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: Colors.blue),
                    ),
                    child: Center(
                      child: Text(
                        "Day ${index + 1}",
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.blue,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        day["day"]!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      _section("🌅 Morning", day["morning"]!),
                      _section("☀️ Afternoon", day["afternoon"]!),
                      _section("🌙 Evening", day["evening"]!),
                      _section("🍽 Food", day["food"]!),
                      _section("💡 Tips", day["tips"]!),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );  }

  Widget _section(String title, String content) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            content,
            style: const TextStyle(color: Colors.black87),
          ),
        ],
      ),
    );
  }
}