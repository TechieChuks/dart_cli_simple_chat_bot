# Chatbot (CLI)

A simple **command-line chatbot** built with **Dart**.
It uses pattern matching and optional predefined responses from a JSON file to simulate conversational replies.

---

## 📂 Project Structure

```
chatbot/
│
├── main.dart                  // Entry point, interactive chatbot
├── services/
│   └── chatbot_service.dart   // Handles pattern matching and response generation
└── data/
    └── responses.json         // Optional: predefined patterns and responses
```

---

## 🚀 Features

* Interactive chatbot in the terminal
* Pattern-based response generation
* Optional predefined responses loaded from JSON
* Easily extendable with new rules or data

---

## ▶️ Usage

1. Clone the repo:

   ```bash
   git clone https://github.com/your-username/chatbot.git
   cd chatbot
   ```

2. Run the chatbot:

   ```bash
   dart run main.dart
   ```

3. Start chatting with the bot:

   ```
   You: hello
   Bot: Hi there! How can I help you?
   ```

---

## 🛠️ Tech Stack

* **Dart** (CLI application)
* **JSON** (optional response storage)

---

## 📌 Future Improvements

* Add context-aware responses
* Integrate with APIs for real-time data
* GUI or web-based interface

---

## 👤 Author

* **Your Name** – [GitHub Profile](https://github.com/your-username)

---
