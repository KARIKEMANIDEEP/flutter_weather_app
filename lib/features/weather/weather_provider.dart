import 'package:flutter/material.dart';
import 'package:flutter_weather_app/core/weather_api.dart';
import 'package:flutter_weather_app/features/weather/weather_model.dart';

class WeatherProvider extends ChangeNotifier {
  Weather? weather;
  String error = '';
  bool isLoading = false;

  Future<void> getWeather(String city) async {
    isLoading = true;
    error = '';
    notifyListeners();
    try {
      weather = await WeatherApi.fetchWeather(city);
    } catch (e) {
      error = e.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
