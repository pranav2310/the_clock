import 'dart:convert';

import 'package:flutter/rendering.dart';
import 'package:geolocator/geolocator.dart';
import 'package:the_clock/models/weather.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  static const String _apiKey = String.fromEnvironment('WEATHER_API_KEY');
  // Converts raw PM2.5 density into a standard 0-500 AQI Score
  static int calculatePM25AQI(double pm25) {
    if (pm25 <= 12.0) {
      return ((50 / 12.0) * pm25).round();
    } else if (pm25 <= 35.4) {
      return (((100 - 51) / (35.4 - 12.1)) * (pm25 - 12.1) + 51).round();
    } else if (pm25 <= 55.4) {
      return (((150 - 101) / (55.4 - 35.5)) * (pm25 - 35.5) + 101).round();
    } else if (pm25 <= 150.4) {
      return (((200 - 151) / (150.4 - 55.5)) * (pm25 - 55.5) + 151).round();
    } else if (pm25 <= 250.4) {
      return (((300 - 201) / (250.4 - 150.5)) * (pm25 - 150.5) + 201).round();
    } else if (pm25 <= 350.4) {
      return (((400 - 301) / (350.4 - 250.5)) * (pm25 - 250.5) + 301).round();
    } else if (pm25 <= 500.4) {
      return (((500 - 401) / (500.4 - 350.5)) * (pm25 - 350.5) + 401).round();
    } else {
      return 500; // Hazardous maximum
    }
  }
  static Future<Position?> _determinePosition() async{
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if(!serviceEnabled)return null;

    permission = await Geolocator.checkPermission();
    if(permission == LocationPermission.denied){
      permission = await Geolocator.requestPermission();
      if(permission == LocationPermission.denied)return null;
    }
    if(permission == LocationPermission.deniedForever)return null;
    return await Geolocator.getCurrentPosition();
  }
  static Future<Weather?>fetchWeather()async{

    final position = await _determinePosition();

    final double lat = position?.latitude ?? 28.6139;
    final double lon = position?.longitude ?? 77.2090;
    // final double lat = 28.6139;
    // final double lon = 77.2090;

    final weatherUri = Uri.parse('https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$_apiKey&units=metric');
    final aqiUri = Uri.parse('https://api.openweathermap.org/data/2.5/air_pollution?lat=$lat&lon=$lon&appid=$_apiKey');
    try{
      final weatherResponse = await http.get(weatherUri);
      final aqiResponse = await http.get(aqiUri);

      if(weatherResponse.statusCode == 200 && aqiResponse.statusCode == 200){
        final weatherData = jsonDecode(weatherResponse.body);
        final aqiData = jsonDecode(aqiResponse.body);
        print(aqiData);
        return Weather(
          temperature: weatherData['main']['temp'], 
          condition: weatherData['weather'][0]['main'], 
          humidity: weatherData['main']['humidity'],
          // aqi: calculatePM25AQI(aqiData['list'][0]['components']['pm10'].toDouble())
          aqi: aqiData['list'][0]['main']['aqi']
        );
      }
    }catch(e){
      debugPrint('Error fetching weather: $e');
    }
    return null;
  }
}