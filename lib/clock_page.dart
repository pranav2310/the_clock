import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:the_clock/ambient_theme.dart';
import 'package:the_clock/glass_clock_card.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class ClockPage extends StatefulWidget {
  const ClockPage({super.key});

  @override
  State<ClockPage> createState() => _ClockPageState();
}

class _ClockPageState extends State<ClockPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    // Update every minute to refresh the background/gradient logic
    _timer = Timer.periodic(const Duration(minutes: 1), (timer) {
      setState(() {
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    WakelockPlus.disable();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // final theme = getThemeFor(DateTime.now());
    final currentTime = DateTime.now();
    final theme = AmbientTheme(
      bg: const LinearGradient(
        colors: [Color(0xFF0f0c29), Color(0xFF302b63), Color(0xFF24243e)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      contentColor: const Color(0xFFE0E0FF),
      borderColor: Colors.white.withOpacity(0.1),
    );
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          AnimatedContainer(
            duration: const Duration(seconds: 2),
            decoration: BoxDecoration(gradient: theme.bg),
          ),
          Center(child: GlassClockCard(theme: theme , baseTime: currentTime)),  
        ],
      ),
    );
  }
}
