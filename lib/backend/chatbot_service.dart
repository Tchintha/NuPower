import 'package:uuid/uuid.dart';
import '../api/groq_api.dart';

class ChatMessage {
  final String id;
  final String content;
  final bool isUser;
  final DateTime timestamp;
  final List<SearchResult>? searchResults;

  ChatMessage({
    String? id,
    required this.content,
    required this.isUser,
    DateTime? timestamp,
    this.searchResults,
  })  : id = id ?? const Uuid().v4(),
        timestamp = timestamp ?? DateTime.now();
}

class SearchResult {
  final String title;
  final String snippet;
  final String url;

  SearchResult({
    required this.title,
    required this.snippet,
    required this.url,
  });
}

class ChatbotService {
  static final ChatbotService _instance = ChatbotService._internal();

  factory ChatbotService() {
    return _instance;
  }

  ChatbotService._internal();

  final List<ChatMessage> _conversationHistory = [];

  List<ChatMessage> get conversationHistory => _conversationHistory;

  void addMessage(ChatMessage message) {
    _conversationHistory.add(message);
  }

  void clearHistory() {
    _conversationHistory.clear();
  }

  Future<String> generateResponse(String userQuery) async {
    // Collect last 4 question-response pairs for context (approx. 8 messages total)
    // The user specifically asked for "just the last 4 questions"
    final recentHistory = _conversationHistory
        .reversed
        .take(8) // 4 pairs of user-bot messages
        .toList()
        .reversed
        .map((msg) => {
              'role': msg.isUser ? 'user' : 'assistant',
              'content': msg.content,
            })
        .toList();

    // Call Groq API
    return await GroqApi.generateResponse(recentHistory);
  }

  // Legacy context methods removed in favor of Groq API
}
