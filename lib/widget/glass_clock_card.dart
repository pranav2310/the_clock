import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:one_clock/one_clock.dart';
import 'package:the_clock/ambient_theme.dart';
import 'package:intl/intl.dart';
import 'package:the_clock/widget/seconds_border_painer.dart';

class GlassClockCard extends StatefulWidget{
  final AmbientTheme theme;
  final DateTime baseTime;

  const GlassClockCard({
    super.key, 
    required this.theme, 
    required this.baseTime,
  });

  @override
  State<GlassClockCard> createState() => _GlassClockCardState();
}

class _GlassClockCardState extends State<GlassClockCard> with SingleTickerProviderStateMixin{
  late Ticker _ticker;
  double currentSeconds = 0.0;
  bool _isFilling = true;
  late DateTime _displayedTime;
  String _dayName = '';
  String _dateString = '';
  String _greeting = '';

  @override
  void initState() {
    super.initState();
    _updateTimeStrings(DateTime.now());

    _ticker = createTicker((Duration elapsed){
      final now = DateTime.now();
      final newSeconds = now.second + now.millisecond / 1000;
      final isFilling = now.minute %2 ==0;
      if(now.minute != _displayedTime.minute || now.hour != _displayedTime.hour || now.day != _displayedTime.day){
        setState(() {
          _updateTimeStrings(now);
        });
      }else if((newSeconds - currentSeconds).abs() > 0.01){
        setState(() {
          currentSeconds = newSeconds;
          _isFilling = isFilling;
        });
      }
    });

    _ticker.start();
  }

  void _updateTimeStrings(DateTime now){
    _displayedTime = now;
    _dayName = DateFormat('EEEE').format(now).toUpperCase();
    _dateString = DateFormat('d MMMM yyyy').format(now);
    _greeting = "GOOD ${now.hour<5?'NIGHT':now.hour<12?'MORNING':now.hour<18?'AFTERNOON':'EVENING'}";
  }
  
  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
          duration: const Duration(milliseconds: 100),
          child: CustomPaint(
            painter: SecondsBorderPainter(
              seconds: currentSeconds,
              color: widget.theme.contentColor.withValues(alpha: 0.5),
              isFilling: _isFilling,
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
                        color: Colors.white.withValues(alpha:0.1),
                        borderRadius: BorderRadius.circular(32),
                        border: Border.all(
                          color: widget.theme.borderColor.withValues(alpha:0.05),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _greeting,
                            style: TextStyle(
                              color: widget.theme.contentColor.withValues(alpha:0.6),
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
                                datetime: _displayedTime,
                                showSeconds: false,
                                digitalClockTextColor: widget.theme.contentColor,
                                textScaleFactor:
                                    5.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _dayName,
                            style: TextStyle(
                              letterSpacing: 6,
                              color: widget.theme.contentColor,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _dateString,
                            style: TextStyle(
                              letterSpacing: 1.2,
                              color: widget.theme.contentColor.withValues(alpha:0.7),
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
  }
}