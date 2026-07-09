import 'package:flutter/material.dart';

class SecondsBorderPainter extends CustomPainter {
  final double seconds; // 0.0 to 60.0
  final Color color;
  final bool isFilling;

  SecondsBorderPainter({
    required this.seconds, 
    required this.color, 
    required this.isFilling
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.5)
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    const double screenInset = 6.0;
    final rect = (Offset.zero & size).deflate((paint.strokeWidth/2)+screenInset);

    final RRect rrect = RRect.fromRectAndRadius(rect, const Radius.circular(48));
    final Path path = Path()..addRRect(rrect);

    double progress = (seconds % 60) / 60;
    double start;
    double end;


    final pathMetrics = path.computeMetrics().first;
    final totalLength = pathMetrics.length;

    if(isFilling){
      start = 0.0;
      end = progress*totalLength;
    }
    else{
      start = totalLength * progress;
      end = totalLength;
    }
    if(end<=start)return;

    final double topCenterOffset = size.width/2;

    double shiftedStart = (start + topCenterOffset)%totalLength;
    double shiftedEnd = (end + topCenterOffset)%totalLength;

    Path extractPath = Path();

    if(shiftedEnd<shiftedStart){
      extractPath.addPath(pathMetrics.extractPath(shiftedStart, totalLength), Offset.zero);
      extractPath.addPath(pathMetrics.extractPath(0, shiftedEnd), Offset.zero);
    }
    else{
      extractPath.addPath(pathMetrics.extractPath(shiftedStart, shiftedEnd), Offset.zero);
    }

    canvas.drawPath(
      extractPath,
      paint..maskFilter = const MaskFilter.blur(BlurStyle.solid, 4),
    );
    
    canvas.drawPath(
      extractPath, 
      paint..maskFilter = null..color = color
    );
  }

  @override
  bool shouldRepaint(SecondsBorderPainter oldDelegate) => 
      oldDelegate.seconds != seconds || 
      oldDelegate.isFilling != isFilling || 
      oldDelegate.color != color;
}