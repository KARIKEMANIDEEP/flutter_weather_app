import 'package:flutter/material.dart';
import 'package:flutter_weather_app/features/weather/weather_provider.dart';
import 'package:provider/provider.dart';

import 'app.dart';

void main() {
  runApp(ChangeNotifierProvider(
    create: (_) => WeatherProvider(),
    child: const MyApp(),
  ));
}
