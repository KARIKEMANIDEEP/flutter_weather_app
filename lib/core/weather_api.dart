import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter_weather_app/features/weather/weather_model.dart';
import 'package:http/http.dart' as http;

class WeatherApi {
  static const String _apiKey = "9c3f734195e64e1e6fcbf7ac2166be40";

  static Future<Weather> fetchWeather(String city) async {
    final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$_apiKey&units=metric'
        // 'https://api.openweathermap.org/data/2.5/weather?lat=44.34&lon=10.99&appid=${_apiKey}'
    );
    final response = await http.get(url);
    if(kDebugMode){
      print(response.body);
    }
    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("City not found");

    }
  }
}
