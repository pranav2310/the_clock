import 'package:flutter/material.dart';

class SecondsBorderPainter extends CustomPainter {
  final double seconds; // 0.0 to 60.0
  final Color color;

  SecondsBorderPainter({required this.seconds, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..color = color.withOpacity(0.5)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final RRect rrect = RRect.fromRectAndRadius(rect, const Radius.circular(32));
    final Path path = Path()..addRRect(rrect);

    double progress = (seconds % 60) / 60;

    final pathMetrics = path.computeMetrics().first;
    final extractPath = pathMetrics.extractPath(
      0,
      pathMetrics.length * progress,
    );

    canvas.drawPath(
      extractPath,
      paint..maskFilter = const MaskFilter.blur(BlurStyle.solid, 4),
    );
    
    canvas.drawPath(extractPath, paint..maskFilter = null..color = color);
  }

  @override
  bool shouldRepaint(SecondsBorderPainter oldDelegate) => 
      oldDelegate.seconds != seconds;
}