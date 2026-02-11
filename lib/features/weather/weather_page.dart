import 'package:flutter_weather_app/features/weather/weather_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();
    final controller = TextEditingController();
    return Scaffold(
      appBar: AppBar(title: const Text("Weather"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                  labelText: 'City', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  context
                      .read<WeatherProvider>()
                      .getWeather(controller.text.trim());
                }
              },
              child: const Text("Get Weather!"),
            ),
            const SizedBox(height: 20),
            if (provider.isLoading)
              const CircularProgressIndicator(
                color: Colors.amberAccent,
              ),
            if (provider.error.isNotEmpty)
              Text(provider.error, style: const TextStyle(color: Colors.red)),
            if (provider.weather != null)
              Column(
                children: [
                  Text('City : ${provider.weather!.city}',
                      style: const TextStyle(fontWeight: FontWeight.bold,fontSize: 36)),
                  const SizedBox(height: 8),
                  Text('Temp : ${provider.weather!.temperature}',
                      style: const TextStyle(fontSize: 24)),
                  const SizedBox(height: 8),
                  Text('Description : ${provider.weather!.description}',
                      style: const TextStyle(fontSize: 12))
                ],
              )
          ],
        ),
      ),
    );
  }
}
