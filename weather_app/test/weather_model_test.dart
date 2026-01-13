// test/weather_model_test.dart

import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';

// Assuming your Weather model is in 'lib/models/weather.dart'
// Please adjust the import path if your file structure is different.
import 'package:weather_app/models/weather.dart';

// A realistic JSON response sample for Manila, Philippines from the OpenWeatherMap API.
// This data was fetched to simulate a real API call.
const String manilaApiSample = '''
{
  "coord": {
    "lon": 120.9822,
    "lat": 14.6042
  },
  "weather": [
    {
      "id": 803,
      "main": "Clouds",
      "description": "broken clouds",
      "icon": "04d"
    }
  ],
  "base": "stations",
  "main": {
    "temp": 30.15,
    "feels_like": 35.15,
    "temp_min": 28.8,
    "temp_max": 30.95,
    "pressure": 1009,
    "humidity": 69
  },
  "visibility": 10000,
  "wind": {
    "speed": 4.63,
    "deg": 100
  },
  "clouds": {
    "all": 75
  },
  "dt": 1673582400,
  "sys": {
    "type": 2,
    "id": 2002206,
    "country": "PH",
    "sunrise": 1673562000,
    "sunset": 1673602800
  },
  "timezone": 28800,
  "id": 1701668,
  "name": "Manila",
  "cod": 200
}
''';

void main() {
  // Group of tests for the Weather model
  group('Weather Model', () {
    // Test case for the fromJson factory method
    test('should correctly deserialize JSON into a Weather object', () {
      // 1. ARRANGE
      // Decode the realistic JSON string into a Dart Map.
      final Map<String, dynamic> jsonMap =
      json.decode(manilaApiSample) as Map<String, dynamic>;

      // 2. ACT
      // Use the fromJson factory constructor to create a Weather instance.
      final weatherModel = Weather.fromJson(jsonMap);

      // 3. ASSERT
      // Verify that all the properties of the Weather object match the data
      // from the JSON sample.
      expect(weatherModel, isA<Weather>());
      expect(weatherModel.cityName, 'Manila');
      expect(weatherModel.temperature, 30.15);
      expect(weatherModel.mainCondition, 'Clouds');
      expect(weatherModel.humidity, 69);
      expect(weatherModel.windSpeed, 4.63);
    });

    test('should handle missing optional fields gracefully', () {
      // 1. ARRANGE
      // Create a JSON map with some fields missing (e.g., 'wind', 'weather')
      final incompleteJson = {
        "name": "Manila",
        "main": {"temp": 25.5, "humidity": 80}
      };

      // 2. ACT
      final weatherModel = Weather.fromJson(incompleteJson);

      // 3. ASSERT
      // Verify that the required fields are parsed correctly and optional fields
      // are handled (e.g., set to null or a default value, depending on your model's implementation).
      expect(weatherModel.cityName, "Manila");
      expect(weatherModel.temperature, 25.5);
      expect(weatherModel.humidity, 80);

      // These fields were not in the JSON, so they should be null.
      expect(weatherModel.mainCondition, isNull);
      expect(weatherModel.windSpeed, isNull);
    });
  });
}