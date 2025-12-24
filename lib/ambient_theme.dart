import 'package:flutter/material.dart';

class AmbientTheme {
  final LinearGradient bg;
  final Color contentColor;
  final Color borderColor;

  AmbientTheme({
    required this.bg,
    required this.contentColor,
    required this.borderColor,
  });
}

AmbientTheme getThemeFor(DateTime now) {
  final hour = now.hour;

  if (hour >= 5 && hour < 12) {
    return AmbientTheme(
      bg: const LinearGradient(
        colors: [Color(0xFF74EBD5), Color(0xFFACB6E5)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      contentColor: const Color(0xFF2C3E50), // Deep navy-grey for clarity
      borderColor: const Color(0xFF2C3E50).withOpacity(0.1),
    );
  } else if (hour >= 17 && hour < 20) {
    return AmbientTheme(
      bg: const LinearGradient(
        colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      contentColor: Colors.white,
      borderColor: Colors.white.withOpacity(0.4),
    );
  } else if (hour >= 12 && hour < 17) {
    return AmbientTheme(
      bg: const LinearGradient(
        colors: [Color(0xFF2980B9), Color(0xFF6DD5FA), Color(0xFFFFFFFF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        stops: [0.0, 0.5, 1.0],
      ),
      contentColor: const Color(0xFF1B4F72),
      borderColor: const Color(0xFF1B4F72).withOpacity(0.15),
    );
  } else {
    return AmbientTheme(
      bg: const LinearGradient(
        colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      contentColor: const Color(0xFFE0E0FF), 
      borderColor: Colors.white.withOpacity(0.1),
    );
  }
}