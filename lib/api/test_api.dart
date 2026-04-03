import 'dart:convert';
import 'package:http/http.dart' as http;

Future<void> main() async {
  const String apiKey = 'ylp52RLZd1urxn3iW3yrD3ohmgVSBM8v';
  const double lat = 42.34;
  const double lng = -71.04;

  final endpoints = ['air', 'water', 'weather', 'uv', 'noise'];

  for (var endpoint in endpoints) {
    final url = Uri.parse('https://api.meersens.com/environment/public/$endpoint/current?lat=$lat&lng=$lng');
    print('\nFetching $endpoint...');
    final response = await http.get(url, headers: {'apikey': apiKey});
    print('Status: ${response.statusCode}');
    if (response.statusCode == 200) {
      print('Body: ${response.body}');
    } else {
      print('Failed: ${response.reasonPhrase}');
    }
  }
}
