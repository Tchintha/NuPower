import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class EnvironmentData {
  final String? airQualityIndex;
  final String? temperature;
  final String? windSpeed;
  final String? uvIndex;

  EnvironmentData({
    this.airQualityIndex,
    this.temperature,
    this.windSpeed,
    this.uvIndex,
  });
}

class EnvironmentApiService {
  static const String _baseUrl = 'https://api.meersens.com/environment/public';
  static const String _apiKey = 'ylp52RLZd1urxn3iW3yrD3ohmgVSBM8v';

  static Future<EnvironmentData> fetchEnvironmentData(double lat, double lng) async {
    final headers = {'apikey': _apiKey};

    debugPrint('Fetching environment data for lat: $lat, lng: $lng');

    try {
      final results = await Future.wait([
        // Air Quality
        http.get(Uri.parse('$_baseUrl/air/current?lat=$lat&lng=$lng'), headers: headers)
            .timeout(const Duration(seconds: 10))
            .catchError((_) => http.Response('{"found":false}', 408)),
        // Weather
        http.get(Uri.parse('$_baseUrl/weather/current?lat=$lat&lng=$lng'), headers: headers)
            .timeout(const Duration(seconds: 10))
            .catchError((_) => http.Response('{"found":false}', 408)),
        // UV
        http.get(Uri.parse('$_baseUrl/uv/current?lat=$lat&lng=$lng'), headers: headers)
            .timeout(const Duration(seconds: 10))
            .catchError((_) => http.Response('{"found":false}', 408)),
      ]);

      String? airQualityIndex;
      String? temperature;
      String? windSpeed;
      String? uvIndex;

      // Parse Air
      debugPrint('Air API response: ${results[0].statusCode}');
      if (results[0].statusCode == 200) {
        final airJson = json.decode(results[0].body);
        if (airJson['found'] == true && airJson['index'] != null) {
          final val = airJson['index']['value'];
          if (val != null) {
            airQualityIndex = num.tryParse(val.toString())?.toStringAsFixed(1);
          }
        }
      }

      // Parse Weather
      debugPrint('Weather API response: ${results[1].statusCode}');
      if (results[1].statusCode == 200) {
        final weatherJson = json.decode(results[1].body);
        if (weatherJson['found'] == true && weatherJson['parameters'] != null) {
          final tempVal = weatherJson['parameters']['temperature']?['value'];
          if (tempVal != null) {
            temperature = num.tryParse(tempVal.toString())?.toStringAsFixed(1);
          }

          final windVal = weatherJson['parameters']['wind_speed']?['value'];
          if (windVal != null) {
            windSpeed = num.tryParse(windVal.toString())?.toStringAsFixed(1);
          }
        }
      }

      // Parse UV
      debugPrint('UV API response: ${results[2].statusCode}');
      if (results[2].statusCode == 200) {
        final uvJson = json.decode(results[2].body);
        if (uvJson['found'] == true && uvJson['index'] != null) {
          final val = uvJson['index']['value'];
          if (val != null) {
            uvIndex = num.tryParse(val.toString())?.toStringAsFixed(1);
          }
        }
      }

      return EnvironmentData(
        airQualityIndex: airQualityIndex,
        temperature: temperature,
        windSpeed: windSpeed,
        uvIndex: uvIndex,
      );
    } catch (e) {
      debugPrint('Error in fetchEnvironmentData: $e');
      throw Exception('Failed to fetch environment data: $e');
    }
  }
}
