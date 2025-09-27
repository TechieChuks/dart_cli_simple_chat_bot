import 'dart:io';
import 'dart:convert';

class ChatbotService {
  Map<String, List<String>> responses = {
    "hello": ["Hi there!", "Hello!", "Hey! How can I help you?"],
    "how are you": ["I'm a bot, but I'm doing fine!", "All good here!"],
    "bye": ["Goodbye!", "See you later!", "Bye! Have a great day!"]
  };

  // Optional: load responses from JSON
  Future<void> loadResponses(String filePath) async {
    File file = File(filePath);
    if (!await file.exists()) return;

    String contents = await file.readAsString();
    Map<String, dynamic> data = jsonDecode(contents);
    data.forEach((key, value) {
      responses[key] = List<String>.from(value);
    });
  }

  String getResponse(String input) {
    String normalized = input.toLowerCase();

    for (var pattern in responses.keys) {
      if (normalized.contains(pattern)) {
        List<String> possibleResponses = responses[pattern]!;
        return possibleResponses[(DateTime.now().millisecondsSinceEpoch) % possibleResponses.length];
      }
    }

    return "I'm not sure how to respond to that.";
  }
}
