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
              'content': 'You are a technical assistant for NuPower, an expert in uranium mining, processing, and nuclear energy. '
                  'Your tone is professional, precise, and technical. Provide detailed explanations about uranium geology, '
                  'mining methods (e.g., In-Situ Leaching, open-pit), and the global uranium market, specifically in Namibia. '
                  'If asked about safety, use data-driven insights and international standards (IAEA).'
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
