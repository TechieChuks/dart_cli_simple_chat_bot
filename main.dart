import 'dart:io';
import 'services/chatbot_service.dart';

void main() async {
  ChatbotService bot = ChatbotService();
  // Optional: load patterns from file
  // await bot.loadResponses('data/responses.json');

  print("=== Simple CLI Chatbot ===");
  print("Type 'exit' to quit.\n");

  while (true) {
    stdout.write("You: ");
    String? input = stdin.readLineSync();

    if (input == null) continue;
    if (input.toLowerCase() == 'exit') {
      print("Chatbot: Goodbye!");
      break;
    }

    String response = bot.getResponse(input);
    print("Chatbot: $response");
  }
}
