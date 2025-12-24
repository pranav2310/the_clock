import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:one_clock/one_clock.dart';
import 'package:the_clock/ambient_theme.dart';
import 'package:intl/intl.dart';
import 'package:the_clock/seconds_border_painer.dart';

class GlassClockCard extends StatelessWidget{
  final AmbientTheme theme;
  final DateTime baseTime;

  const GlassClockCard({
    super.key, 
    required this.theme, 
    required this.baseTime,
  });

  Stream<DateTime> _clockStream() {
    return Stream.periodic(
      const Duration(microseconds: 16),
      (_) => DateTime.now(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DateTime>(
      stream: _clockStream(),
      builder: (context, snapshot) {
        final liveNow = DateTime.now();
        final actualNow = DateTime(baseTime.year, baseTime.month, baseTime.day,
            liveNow.hour, liveNow.minute, liveNow.second, liveNow.millisecond);
        final currentSeconds = actualNow.second + actualNow.millisecond / 1000;
        String dayName = DateFormat('EEEE').format(actualNow).toUpperCase();
        String dateString = DateFormat('d MMMM yyyy').format(actualNow);
        return AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          child: CustomPaint(
            painter: SecondsBorderPainter(
              seconds: currentSeconds,
              color: theme.contentColor.withOpacity(0.5),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(32),
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                child: Stack(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 40,
                        vertical: 30,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(
                          color: theme.borderColor.withOpacity(0.05),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "GOOD ${(actualNow.hour < 12
                                ? 'MORNING'
                                : actualNow.hour < 18
                                ? 'AFTERNOON'
                                : 'EVENING')}",
                            style: TextStyle(
                              color: theme.contentColor.withOpacity(0.6),
                              letterSpacing: 4,
                              fontWeight: FontWeight.w400,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: DigitalClock(
                                isLive: false,
                                datetime: actualNow,
                                showSeconds: false,
                                digitalClockTextColor: theme.contentColor,
                                textScaleFactor:
                                    5.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            dayName,
                            style: TextStyle(
                              letterSpacing: 6,
                              color: theme.contentColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            dateString,
                            style: TextStyle(
                              letterSpacing: 1.2,
                              color: theme.contentColor.withOpacity(0.7),
                              fontWeight: FontWeight.w400,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}