// Custom clipper to create irregular paper-like edges
import "package:flutter/material.dart";

// Custom painter for card aesthetics/background pattern
class CardAestheticsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.1)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;

    // Draw some subtle decorative lines
    final path = Path();
    path.moveTo(size.width * 0.7, 0);
    path.quadraticBezierTo(
        size.width * 0.9, size.height * 0.3, size.width, size.height * 0.6);

    canvas.drawPath(path, paint);

    // Add some circles
    canvas.drawCircle(
        Offset(size.width * 0.8, size.height * 0.2), size.width * 0.1, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
