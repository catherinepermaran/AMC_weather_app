import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:http/http.dart'; // Specifically for ClientException
import '../models/weather.dart';

class WeatherService {
  // --- Constants ---
  static const String _apikey = '9edc05377e23a478ec9bffff3d32509d';
  static const String _authority = 'api.openweathermap.org';
  static const String _path = '/data/2.5/weather';

  /// Fetches weather data for a given city name from the OpenWeatherMap API.
  ///
  /// Throws a specific [Exception] if the city is not found (404), if there's a
  /// server error, or if there is a network/client issue.
  static Future<Weather> getWeather(String cityName) async {
    // Use Uri.https for safe and reliable URL construction.
    // It correctly handles query parameters and special characters.
    final uri = Uri.https(_authority, _path, {
      'q': cityName,
      'appid': _apikey,
      'units': 'metric', // Request temperature in Celsius
    });

    try {
      final http.Response response = await http.get(uri);

      // --- Handle Different HTTP Responses ---
      if (response.statusCode == 200) {
        // Success: Decode the JSON and create a Weather object.
        final Map<String, dynamic> data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        // Common User Error: City not found.
        throw Exception('City not found. Please check the spelling.');
      } else {
        // Other Server Errors (e.g., 500, 401 Unauthorized).
        throw Exception(
            'Failed to load weather data. Status code: ${response.statusCode}');
      }
    } on ClientException {
      // --- Handle Network/Client Errors ---
      // This catches errors like no internet connection or DNS failures.
      throw Exception(
          'Failed to connect to the weather service. Please check your internet connection.');
    } catch (e) {
      // Catch any other unexpected errors.
      throw Exception('An unexpected error occurred: $e');
    }
  }
}