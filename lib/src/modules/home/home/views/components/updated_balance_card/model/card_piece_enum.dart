import "dart:ui";

class Particle {
  final double startX, startY;
  final double targetX, targetY;
  final double size;
  final Color color;
  final double delay;

  Particle({
    required this.startX,
    required this.startY,
    required this.targetX,
    required this.targetY,
    required this.size,
    required this.color,
    required this.delay,
  });
}
