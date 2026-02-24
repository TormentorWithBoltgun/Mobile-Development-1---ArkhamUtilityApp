import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class City {
  final String name;
  final double lat;
  final double lon;

  City(this.name, this.lat, this.lon);
}

// Kaupungit ja koordinaatit
final List<City> cities = [
  City('Helsinki', 60.1699, 24.9384),
  City('Lohja', 60.2486, 24.0653),
  City('Nummela', 60.3333, 24.3333),
  City('Tornio', 65.8481, 24.1466),
];

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  // Hae sää kaupungille
  Future<Map<String, dynamic>> fetchWeather(double lat, double lon) async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon&current_weather=true',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Sään haku epäonnistui');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: cities.length,
      itemBuilder: (context, index) {
        final city = cities[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: FutureBuilder<Map<String, dynamic>>(
            future: fetchWeather(city.lat, city.lon),
            builder: (context, snapshot) {
              // Ladataan
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const ListTile(
                  title: Text('Ladataan säätä...'),
                );
              }

              // Error
              if (snapshot.hasError) {
                return ListTile(
                  title: Text(city.name),
                  subtitle: const Text('Virhe haettaessa säätä'),
                );
              }

              // Data saatu
              final weather = snapshot.data!['current_weather'];

              return ListTile(
                leading: const Icon(Icons.cloud),
                title: Text(city.name),
                subtitle: Text(
                  '🌡 ${weather['temperature']} °C   💨 ${weather['windspeed']} m/s',
                ),
              );
            },
          ),
        );
      },
    );
  }
}
