import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:one_clock/one_clock.dart';
import 'package:the_clock/ambient_theme.dart';
import 'package:intl/intl.dart';
import 'package:the_clock/models/weather.dart';
import 'package:the_clock/service/weather_service.dart';

class GlassClockCard extends StatefulWidget {
  final AmbientTheme theme;

  const GlassClockCard({
    super.key,
    required this.theme,
  });

  @override
  State<GlassClockCard> createState() => _GlassClockCardState();
}

class _GlassClockCardState extends State<GlassClockCard>{
  late DateTime _displayedTime;
  String _dayName = '';
  String _dateString = '';
  Timer? _timer;

  Weather? _currentWeather;
  Timer? _weatherTimer;

  String getWeatherAnimation(String condition){
    switch(condition.toLowerCase()){
      case 'sunny':
        return 'assets/lottie/sunny.json';
      case 'clouds':
        return 'assets/lottie/cloudy.json';
      case 'rain':
        return 'assets/lottie/rainy.json';
      case 'snow':
        return 'assets/lottie/snowy.json';
      default:
        return 'assets/lottie/sunny.json';
    }
  }

  @override
  void initState() {
    super.initState();
    _updateTimeStrings(DateTime.now());
    _timer = Timer.periodic(const Duration(seconds:1),(_){
      final currentTime = DateTime.now();
      if(currentTime.minute!=_displayedTime.minute || currentTime.hour!=_displayedTime.hour || currentTime.day!=_displayedTime.day){
        setState(() {
          _updateTimeStrings(currentTime);
        });
      }
    });
    _fetchWeather();
    _weatherTimer = Timer.periodic(const Duration(hours:1), (_)=>(_fetchWeather()));
  }

  Future<void> _fetchWeather() async {
    final weather = await WeatherService.fetchWeather();
    if (weather != null && mounted) {
      setState(() {
        _currentWeather = weather;
      });
    }
  }

  void _updateTimeStrings(DateTime now) {
    _displayedTime = now;
    _dayName = DateFormat('EEEE').format(now).toUpperCase();
    _dateString = DateFormat('d MMMM yyyy').format(now);
  }

  @override
  void dispose() {
    _weatherTimer?.cancel();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final String? _currentEvent = null; // Placeholder for current event logic
    return SizedBox.expand(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.05),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if(_currentWeather != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Lottie.asset(
                      getWeatherAnimation(_currentWeather!.condition),
                      width: 60,
                      height: 60,
                    ),
                    Icon(Icons.thermostat, color: widget.theme.contentColor, size: 24),
                    const SizedBox(width: 4),
                    Text(
                      '${_currentWeather!.temperature.toStringAsFixed(1)}°C',
                      style: TextStyle(
                        color: widget.theme.contentColor,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(width: 1.5, height: 20, color: widget.theme.contentColor.withValues(alpha: 0.3)),
                    const SizedBox(width: 16),
                    Icon(Icons.water_drop_outlined, color: widget.theme.contentColor, size: 22),
                    const SizedBox(width: 4),
                    Text(
                      '${_currentWeather!.humidity}%',
                      style: TextStyle(
                        color: widget.theme.contentColor.withValues(alpha: 0.8),
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Container(width: 1.5, height: 20, color: widget.theme.contentColor.withValues(alpha: 0.3)),
                    const SizedBox(width: 16),
                    Icon(Icons.air, color: widget.theme.contentColor, size: 22),
                    const SizedBox(width: 6),
                    Text(
                      'AQI ${_currentWeather!.aqi} (${_currentWeather!.aqiStatus})',
                      style: TextStyle(
                        color: widget.theme.contentColor.withValues(alpha: 0.8),
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.contain,
                  child: DigitalClock(
                    isLive: true,
                    showSeconds: false,
                    digitalClockTextColor: widget.theme.contentColor,
                    textScaleFactor: 15.0,
                  ),
                ),
              ),
              // const SizedBox(height: 2),
              Column(
                children: [
                  Text(
                    '$_dayName, $_dateString',
                    style: TextStyle(
                      letterSpacing: 6,
                      color: widget.theme.contentColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                    ),
                  ),
                  if(_currentEvent != null)...[
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: widget.theme.contentColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: widget.theme.contentColor.withValues(alpha: 0.2),
                        ),
                      ),
                      child: Text(
                        _currentEvent,
                        style: TextStyle(
                          color: widget.theme.contentColor,
                          fontSize: 18,
                          letterSpacing: 1.2
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ]
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
