class Weather {
  final String city;
  final double temperature;
  final String condition;
  final String icon;

  Weather({
    required this.city,
    required this.temperature,
    required this.condition,
    required this.icon,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      city: json['city'] ?? 'Unknown',
      temperature: (json['temperature'] as num).toDouble(),
      condition: json['condition'] ?? 'Clear',
      icon: json['icon'] ?? '☀️',
    );
  }

  Map<String, dynamic> toJson() => {
        'city': city,
        'temperature': temperature,
        'condition': condition,
        'icon': icon,
      };
}

class Forecast {
  final DateTime date;
  final double temperature;
  final String condition;

  Forecast({
    required this.date,
    required this.temperature,
    required this.condition,
  });

  factory Forecast.fromJson(Map<String, dynamic> json) {
    return Forecast(
      date: DateTime.parse(json['date']),
      temperature: (json['temperature'] as num).toDouble(),
      condition: json['condition'] ?? 'Clear',
    );
  }

  Map<String, dynamic> toJson() => {
        'date': date.toIso8601String(),
        'temperature': temperature,
        'condition': condition,
      };
}
