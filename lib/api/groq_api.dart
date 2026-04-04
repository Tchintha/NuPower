import 'dart:convert';
import 'package:http/http.dart' as http;

class GroqApi {
  static const String _baseUrl = 'https://api.groq.com/openai/v1/chat/completions';
  static const String _apiKey = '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';
  static const String _model = 'llama-3.3-70b-versatile';

  static Future<String> generateResponse(List<Map<String, String>> history) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {
          'Authorization': 'Bearer $_apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': _model,
          'messages': [
            {
              'role': 'system',
              'content': 'You are a technical assistant for NuPower, an expert in uranium mining and nuclear energy. '
                  'Your tone is professional, precise, and extremely concise. Provide short, direct answers. '
                  'When provided with environmental data (like air quality, noise, water, etc.), summarize it briefly '
                  'and include this exact tag at the end of your message: [[ANALYTICS:{"type":"env","data":{...}}]] '
                  'where the data matches the provided context. Do NOT use icons in your text.'
            },
            ...history,
          ],
          'temperature': 0.7,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['choices'][0]['message']['content'];
      } else {
        throw Exception('Failed to generate response: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      return 'Error connecting to NuChat service: $e';
    }
  }
}
