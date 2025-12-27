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

  static AmbientTheme getThemeFor(DateTime now) {
    final hour = now.hour;

    if (hour >= 5 && hour < 12) {
      return AmbientTheme(
        bg: const LinearGradient(
          colors: [Color(0xFFE3F2FD), Color(0xFF80DEEA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        contentColor: const Color(0xFF263238),
        borderColor: const Color(0xFF2C3E50).withValues(alpha: 0.1),
      );
    } else if (hour >= 12 && hour < 17) {
      return AmbientTheme(
        bg: const LinearGradient(
          colors: [Color(0xFF2193b0), Color(0xFF6dd5ed)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        contentColor: Colors.white,
        borderColor: Colors.white.withValues(alpha:0.4),
      );
    } else if (hour >= 17 && hour < 20) {
      return AmbientTheme(
        bg: const LinearGradient(
          colors: [Color(0xFFFFD54F), Color(0xFFF06292)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          // stops: [0.0, 0.5, 1.0],
        ),
        contentColor: const Color(0xFF4E342E),
        borderColor: const Color(0xFF1B4F72).withValues(alpha:0.15),
      );
    } else {
      return AmbientTheme(
        bg: const LinearGradient(
          colors: [Color(0xFF1A237E), Color(0xFF121212)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        contentColor: const Color(0xFFC5CAE9), 
        borderColor: Colors.white.withValues(alpha:0.1),
      );
    }
  }
}
