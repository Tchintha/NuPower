import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class EnvironmentData {
  final Map<String, dynamic>? current;
  final List<dynamic>? forecast;
  final List<dynamic>? history;

  EnvironmentData({this.current, this.forecast, this.history});

  // Backward compatibility getters
  String? get airQualityIndex => current?['air']?.toString();
  String? get temperature => current?['temp']?.toString();
  String? get windSpeed => current?['wind']?.toString();
  String? get uvIndex => current?['uv']?.toString();

  Map<String, dynamic> toJson() => {
    'current': current,
    'forecast': forecast,
    'history': history,
  };
}

class EnvironmentApiService {
  static const String _baseUrl = 'https://api.meersens.com/environment/public';
  static const String _apiKey = 'ylp52RLZd1urxn3iW3yrD3ohmgVSBM8v';

  static Future<EnvironmentData> fetchCompleteData(double lat, double lng, {String mode = 'current'}) async {
    final headers = {'apikey': _apiKey};
    final categories = ['air', 'weather', 'uv', 'noise', 'pollen', 'water-quality'];
    
    if (mode == 'forecast') {
      final results = await Future.wait(categories.map((cat) => 
        http.get(Uri.parse('$_baseUrl/$cat/forecast?lat=$lat&lng=$lng'), headers: headers)
          .timeout(const Duration(seconds: 10))
          .catchError((_) => http.Response('{"found":false}', 408))
      ));
      final forecast = _parseListResults(results);
      return EnvironmentData(forecast: forecast);
    } else if (mode == 'history') {
      final results = await Future.wait(categories.map((cat) => 
        http.get(Uri.parse('$_baseUrl/$cat/history?lat=$lat&lng=$lng'), headers: headers)
          .timeout(const Duration(seconds: 10))
          .catchError((_) => http.Response('{"found":false}', 408))
      ));
      final history = _parseListResults(results);
      return EnvironmentData(history: history);
    } else {
      final results = await Future.wait(categories.map((cat) => 
        http.get(Uri.parse('$_baseUrl/$cat/current?lat=$lat&lng=$lng'), headers: headers)
          .timeout(const Duration(seconds: 10))
          .catchError((_) => http.Response('{"found":false}', 408))
      ));
      final current = _parseCurrentResults(results);
      return EnvironmentData(current: current);
    }
  }

  // Backward compatibility alias
  static Future<EnvironmentData> fetchEnvironmentData(double lat, double lng) async {
    return fetchCompleteData(lat, lng, mode: 'current');
  }

  static Map<String, dynamic> _parseCurrentResults(List<http.Response> responses) {
    final Map<String, dynamic> data = {};
    final categories = ['air', 'weather', 'uv', 'noise', 'pollen', 'water'];
    for (int i = 0; i < responses.length; i++) {
      if (responses[i].statusCode == 200) {
        final json = jsonDecode(responses[i].body);
        if (json['found'] == true) {
          if (categories[i] == 'weather') {
            data['temp'] = json['parameters']?['temperature']?['value'];
            data['wind'] = json['parameters']?['wind_speed']?['value'];
            data['humidity'] = json['parameters']?['humidity']?['value'];
          } else {
            data[categories[i]] = json['index']?['value'];
          }
        }
      }
    }
    return data;
  }

  static List<dynamic> _parseListResults(List<http.Response> responses) {
    final List<dynamic> data = [];
    for (var resp in responses) {
      if (resp.statusCode == 200) {
        final json = jsonDecode(resp.body);
        if (json['found'] == true && json['results'] != null) {
          data.addAll(json['results']);
        }
      }
    }
    return data;
  }
}
