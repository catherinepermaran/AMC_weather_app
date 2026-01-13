class Weather {
  final String? cityName;
  final double? temperature;
  final String? mainCondition;
  final String? description;
  final int? humidity;
  final double? windSpeed;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.mainCondition,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    // Safely access nested JSON objects to prevent crashes if a key is missing.
    final mainJson = json['main'] as Map<String, dynamic>?;
    final weatherList = json['weather'] as List<dynamic>?;
    final windJson = json['wind'] as Map<String, dynamic>?;

    return Weather(
      cityName: json['name'],
      temperature: (mainJson?['temp'] as num?)?.toDouble(),
      // Correctly pass the 'main' and 'description' from the first weather item.
      // Check if the list exists and is not empty before accessing it.
      mainCondition: (weatherList != null && weatherList.isNotEmpty) ? weatherList[0]['main'] : null,
      description: (weatherList != null && weatherList.isNotEmpty) ? weatherList[0]['description'] : null,
      humidity: mainJson?['humidity'],
      windSpeed: (windJson?['speed'] as num?)?.toDouble(),
    );
  }
}