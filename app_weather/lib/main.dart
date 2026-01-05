import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WeatherApp(),
    );
  }
}

class WeatherApp extends StatefulWidget {
  @override
  _WeatherAppState createState() => _WeatherAppState();
}

class _WeatherAppState extends State<WeatherApp> {
  String city = "Dhaka";
  double? temp;
  String? weather;

  Future<void> getWeather() async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&appid=28cf33eeec5b88398de8d511107b3b9c&units=metric";

    final response = await http.get(Uri.parse(url));
    final data = json.decode(response.body);

    setState(() {
      temp = data['main']['temp'];
      weather = data['weather'][0]['main'];
    });
  }

  @override
  void initState() {
    super.initState();
    getWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Weather App")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: "Enter city name",
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                city = value;
              },
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: getWeather,
              child: Text("Get Weather"),
            ),
            SizedBox(height: 30),
            temp == null
                ? CircularProgressIndicator()
                : Column(
                    children: [
                      Text(
                        "Temperature: $temp °C",
                        style: TextStyle(fontSize: 20),
                      ),
                      Text(
                        "Weather: $weather",
                        style: TextStyle(fontSize: 20),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
