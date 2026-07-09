import 'package:flutter/material.dart';
import 'package:the_clock/ambient_theme.dart';
import 'package:the_clock/widget/clock_sidebar.dart';
import 'package:the_clock/widget/glass_clock_card.dart';

class ClockPage extends StatelessWidget {
  final AmbientTheme theme;
  const ClockPage({
    super.key, 
    required this.theme,
    });

  @override
  Widget build(BuildContext context) {
    // final currentTime = DateTime.now();

    // final List<String> activeReminders = ['Something'];
    final List<String> priorityTasks = [];
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(child: GlassClockCard(theme: theme)),
        if(priorityTasks.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 32, top: 40, bottom: 40, right: 16),
            child: SizedBox(
              width: 250,
              child: ClockSidebar(title: "Priority", items: priorityTasks, theme: theme)
            )
          ),
        // if(priorityTasks.isNotEmpty)
        //   Positioned(
        //     right: 48, // Safely away from the glowing edge
        //     top: 64,  // Pushed down a bit for aesthetics
        //     bottom: 64,
        //     width: 250,
        //     child: ClockSidebar(title: "Priority Tasks", items: priorityTasks, theme: theme)
        //   )
      ]    
    );
  }
}
