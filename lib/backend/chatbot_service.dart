import 'package:uuid/uuid.dart';
import 'package:geolocator/geolocator.dart';
import '../api/groq_api.dart';
import '../api/environment_api.dart';
import 'dart:convert';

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
    // Detect environmental intent and mode
    final isEnvQuery = _isEnvironmentalQuery(userQuery);
    final mode = _getTemporalMode(userQuery);
    String? envContext;

    if (isEnvQuery) {
      envContext = await _getEnvironmentalContext(mode);
    }

    // Collect last 4 question-response pairs for context
    final recentHistory = _conversationHistory
        .reversed
        .take(8)
        .toList()
        .reversed
        .map((msg) => {
              'role': msg.isUser ? 'user' : 'assistant',
              'content': msg.content,
            })
        .toList();

    // Inject environmental context if available
    if (envContext != null) {
      recentHistory.insert(0, {
        'role': 'system',
        'content': 'CURRENT ENVIRONMENTAL DATA ($mode mode) AT USER LOCATION: $envContext. '
            'If mode is forecast, summarize upcoming trends. If mode is history, summarize past trends. '
            'Be extremely brief. Always include the tag: [[ANALYTICS:{"type":"env","mode":"$mode","data":$envContext}]]'
      });
    }

    // Call Groq API
    return await GroqApi.generateResponse(recentHistory);
  }

  bool _isEnvironmentalQuery(String query) {
    final lower = query.toLowerCase();
    final keywords = [
      'air', 'pollution', 'noise', 'water', 'uv', 'pollen', 'weather', 'environment',
      'smog', 'breathing', 'quality', 'level', 'hot', 'cold', 'temperature', 'rain'
    ];
    return keywords.any((k) => lower.contains(k));
  }

  String _getTemporalMode(String query) {
    final lower = query.toLowerCase();
    if (lower.contains('tomorrow') || lower.contains('forecast') || lower.contains('upcoming') || lower.contains('future') || lower.contains('will it')) {
      return 'forecast';
    }
    if (lower.contains('yesterday') || lower.contains('history') || lower.contains('past') || lower.contains('was it')) {
      return 'history';
    }
    return 'current';
  }

  Future<String?> _getEnvironmentalContext(String mode) async {
    try {
      double lat = -22.56; // Default: Windhoek
      double lng = 17.08;

      try {
        final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.low,
          timeLimit: const Duration(seconds: 3),
        );
        lat = position.latitude;
        lng = position.longitude;
      } catch (_) {}

      final data = await EnvironmentApiService.fetchCompleteData(lat, lng, mode: mode);
      return jsonEncode(data.toJson());
    } catch (e) {
      return null;
    }
  }

  // Legacy context methods removed in favor of Groq API
}
