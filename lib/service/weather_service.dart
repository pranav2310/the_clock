import 'dart:convert';

import 'package:geolocator/geolocator.dart';
import 'package:the_clock/models/weather.dart';
import 'package:http/http.dart' as http;

class WeatherService {
  static const String _apiKey = String.fromEnvironment('WEATHER_API_KEY');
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

    final uri = Uri.parse('https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$_apiKey&units=metric');
    try{
      final response = await http.get(uri);
      if(response.statusCode == 200){
        final data = response.body;
        final jsonData = jsonDecode(data);
        final temperature = jsonData['main']['temp'];
        final condition = jsonData['weather'][0]['main'];
        return Weather(temperature: temperature, condition: condition);
      }
    }catch(e){
      print('Error fetching weather: $e');
    }
    return null;
  }
}