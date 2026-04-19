import 'dart:math';
import 'package:flutter/material.dart';

class FairyParticles extends StatefulWidget {
  @override
  State<FairyParticles> createState() => _FairyParticlesState();
}

class _FairyParticlesState extends State<FairyParticles>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 5),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return CustomPaint(painter: FairyTrailPainter(controller.value));
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

class FairyTrailPainter extends CustomPainter {
  final double value;
  FairyTrailPainter(this.value);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // ✨ moving fairy trail path
    for (int i = 0; i < 100; i++) {
      double progress = i / 100;

      double x = size.width * (0.5 + 0.3 * sin((value * 2 * pi) + i * 0.15));
      double y = size.height * progress;

      paint.color = Colors.white.withOpacity(0.02 + progress * 0.3);

      canvas.drawCircle(Offset(x, y), 2.5 + sin(i + value * 10), paint);
    }

    // ✨ magical glow core
    final glow = Paint()..color = Colors.pinkAccent.withOpacity(0.08);

    canvas.drawCircle(Offset(size.width * 0.5, size.height * 0.4), 140, glow);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
