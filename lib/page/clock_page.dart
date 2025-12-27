import 'package:flutter/material.dart';
import 'package:the_clock/ambient_theme.dart';
import 'package:the_clock/widget/glass_clock_card.dart';

class ClockPage extends StatelessWidget {
  final AmbientTheme theme;
  const ClockPage({super.key, required this.theme});

  @override
  Widget build(BuildContext context) {
    final currentTime = DateTime.now();
    
    return Center(child: GlassClockCard(theme: theme, baseTime: currentTime));
  }
}
