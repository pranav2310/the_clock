import 'package:flutter/material.dart';
import 'package:the_clock/ambient_theme.dart';

class ClockSidebar extends StatelessWidget{
  final String title;
  final List<String> items;
  final AmbientTheme theme;

  const ClockSidebar({super.key,required this.title, required this.items, required this.theme});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: theme.contentColor.withValues(alpha: 0.5),
            letterSpacing: 4,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.separated(
            // Bouncing physics feels premium if you ever decide to manually scroll it
            physics: const BouncingScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (context, index) => const SizedBox(height: 16),
            itemBuilder: (context, index) {
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Icon(
                      Icons.circle,
                      size: 8, 
                      color: theme.contentColor.withValues(alpha: 0.8),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      items[index],
                      style: TextStyle(
                        color: theme.contentColor.withValues(alpha: 0.9),
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                        height: 1.3, // Increases line height slightly for readability
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}