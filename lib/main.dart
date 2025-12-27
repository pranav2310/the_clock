import 'package:flutter/material.dart';
import 'package:the_clock/main_layout.dart';

void main(){
  runApp(TheClock());
}

class TheClock extends StatelessWidget{
  const TheClock({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'the_clock',
      theme: ThemeData.dark(),
      home: const MainLayout()
    );
  }
}