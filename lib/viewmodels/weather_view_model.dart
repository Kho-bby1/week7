import 'package:flutter/material.dart';
import '../models/weather.dart';

enum WeatherStatus { initial, loading, loaded, error }

class WeatherViewModel extends ChangeNotifier {
  Weather? _currentWeather;
  List<Forecast> _forecast = [];
  WeatherStatus _status = WeatherStatus.initial;
  String? _errorMessage;

  // Getters
  Weather? get currentWeather => _currentWeather;
  List<Forecast> get forecast => _forecast;
  WeatherStatus get status => _status;
  String? get errorMessage => _errorMessage;

  /// Fetches weather data and forecast
  Future<void> fetchWeather(String city) async {
    _status = WeatherStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // 1. Check Offline Cache (Pseudo-code)
      // var cachedData = await _cacheService.get('weather_$city');
      // if (cachedData != null) { _currentWeather = Weather.fromJson(cachedData); }

      // 2. Perform API Call
      await Future.delayed(const Duration(seconds: 2)); // Simulating network latency

      // Mocking successful response
      _currentWeather = Weather(
        city: city,
        temperature: 28.5,
        condition: 'Sunny',
        icon: '☀️',
      );

      _forecast = List.generate(5, (index) {
        return Forecast(
          date: DateTime.now().add(Duration(days: index + 1)),
          temperature: 25.0 + index,
          condition: index % 2 == 0 ? 'Cloudy' : 'Sunny',
        );
      });

      // 3. Update Cache (Pseudo-code)
      // await _cacheService.save('weather_$city', _currentWeather!.toJson());

      _status = WeatherStatus.loaded;
    } catch (e) {
      _errorMessage = 'Failed to fetch weather: ${e.toString()}';
      _status = WeatherStatus.error;
    } finally {
      notifyListeners();
    }
  }

  /// Manually refresh data
  Future<void> refresh() async {
    if (_currentWeather != null) {
      await fetchWeather(_currentWeather!.city);
    }
  }
}
