import 'package:flutter/material.dart';

class SecondsBorderPainter extends CustomPainter {
  final double seconds; // 0.0 to 60.0
  final Color color;
  final bool isFilling;

  SecondsBorderPainter({required this.seconds, required this.color, required this.isFilling});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..color = color.withValues(alpha: 0.5)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final RRect rrect = RRect.fromRectAndRadius(rect, const Radius.circular(32));
    final Path path = Path()..addRRect(rrect);

    double progress = (seconds % 60) / 60;

    double start;
    double end;


    final pathMetrics = path.computeMetrics().first;
    final totalLength = pathMetrics.length;
    // final extractPath = pathMetrics.extractPath(
    //   0,
    //   pathMetrics.length * progress,
    // );
    if(isFilling){
      start = 0.0;
      end = progress*totalLength;
    }
    else{
      start = totalLength * progress;
      end = totalLength;
    }
    if(end<=start)return;
    final extractPath = pathMetrics.extractPath(
      start,
      end,
    );

    canvas.drawPath(
      extractPath,
      paint..maskFilter = const MaskFilter.blur(BlurStyle.solid, 4),
    );
    
    canvas.drawPath(extractPath, paint..maskFilter = null..color = color);
  }

  @override
  bool shouldRepaint(SecondsBorderPainter oldDelegate) => 
      oldDelegate.seconds != seconds || oldDelegate.isFilling != isFilling;
}