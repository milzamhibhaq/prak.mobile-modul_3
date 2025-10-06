import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      home: Scaffold(
        appBar: AppBar(title: const Text('Weather App'), centerTitle: true),
        body: const WeatherScreen(),
      ),
    );
  }
}

class WeatherScreen extends StatelessWidget {
  const WeatherScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        // Nama kota
        const Text(
          "Malang",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        // Suhu utama
        const Text(
          "25°",
          style: TextStyle(fontSize: 100, fontWeight: FontWeight.w300),
        ),
        const SizedBox(height: 40),

        // Ikon cuaca dengan label hari
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: const [
            // Minggu
            Column(
              children: [
                Icon(Icons.sunny, size: 40, color: Colors.amber),
                SizedBox(height: 5),
                Text("Minggu"),
                Text("27°C"),
              ],
            ),
            // Senin
            Column(
              children: [
                Icon(Icons.cloudy_snowing, size: 40, color: Colors.blue),
                SizedBox(height: 5),
                Text("Senin"),
                Text("26°C"),
              ],
            ),
            // Selasa
            Column(
              children: [
                Icon(Icons.cloud, size: 40, color: Colors.grey),
                SizedBox(height: 5),
                Text("Selasa"),
                Text("28°C"),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
