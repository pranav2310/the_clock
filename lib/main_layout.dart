import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:the_clock/ambient_theme.dart';
import 'package:the_clock/page/clock_page.dart';
import 'package:the_clock/page/reminders_page.dart';
import 'package:the_clock/page/todo_page.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class MainLayout extends StatefulWidget{
  const MainLayout({super.key});

  @override
  State<StatefulWidget> createState() {
    return _MainLayoutState();
  }
}

class _MainLayoutState extends State<MainLayout>{
  final PageController _pageController = PageController(initialPage: 1);
  Timer? _snapbackTimer;
  Timer? _timer;
  int _lastThemeHour = -1;

  late final ValueNotifier<AmbientTheme> _themeNotifier;

  void _resetSnapBackTimer(){
    _snapbackTimer?.cancel();
    _snapbackTimer = Timer(const Duration(seconds: 30), (){
      if(_pageController.hasClients && _pageController.page != 1){_pageController.animateToPage(
        1,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
      );}
    });
  }

  @override
  void initState() {
    _themeNotifier = ValueNotifier(AmbientTheme.getThemeFor(DateTime.now()));
    WakelockPlus.enable();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setSystemUIChangeCallback((systemOverlaysVisible)async {
      if(!systemOverlaysVisible){
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      }
    });
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _timer = Timer.periodic(const Duration(minutes: 1),(_){
    final now = DateTime.now();
    if(now.hour != _lastThemeHour){
      _lastThemeHour = now.hour;
      _themeNotifier.value = AmbientTheme.getThemeFor(now);
    }
  });
    super.initState();
  }

  @override
  void dispose() {
    _snapbackTimer?.cancel();
    _pageController.dispose();
    _timer?.cancel();
    _themeNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      body: ValueListenableBuilder(
        valueListenable: _themeNotifier,
        builder: (context, theme, child) {
          return Stack(
            children: [
              AnimatedContainer(
                duration:  const Duration(seconds: 2),
                decoration: BoxDecoration(gradient: theme.bg),
              ),
              Listener(
                onPointerDown:(_)=>_resetSnapBackTimer(),
                child: PageView(
                  controller: _pageController,
                  children: [
                    const RemindersPage(),
                    ClockPage(
                      theme: theme,
                    ),
                    const TodoPage()
                  ],
                ),
              ),
            ],
          );
        }
      )
    );
  }
}