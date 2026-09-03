class Weather {
  final double temperature;
  final String condition;
  final int humidity;
  final int aqi;

  String get aqiStatus{
    switch(aqi){
      case 1:
        return "Good";
      case 2:
        return "Fair";
      case 3:
        return "Moderate";
      case 4:
        return "Poor";
      case 5:
        return "Very Poor";
      default:
        return "Unknown";
    }
  }

  Weather({
    required this.temperature, 
    required this.condition, 
    required this.humidity, 
    required this.aqi
  });
}