import 'dart:math';
import 'package:flutter/material.dart';

class FloatingEmotionIcon extends StatefulWidget {
  final IconData icon;
  final Color color;
  final double delay;

  const FloatingEmotionIcon({
    required this.icon,
    required this.color,
    required this.delay,
  });

  @override
  State<FloatingEmotionIcon> createState() => _FloatingEmotionIconState();
}

class _FloatingEmotionIconState extends State<FloatingEmotionIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 4),
    );

    Future.delayed(Duration(milliseconds: (widget.delay * 1000).toInt()), () {
      if (mounted) controller.repeat(reverse: true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final random = Random(widget.delay.hashCode);

    double startX = random.nextDouble();
    double startY = random.nextDouble();

    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        return Positioned(
          left:
              MediaQuery.of(context).size.width *
              (startX + 0.1 * sin(controller.value * 6.28)),
          top:
              MediaQuery.of(context).size.height *
              (startY + controller.value * 0.2),
          child: Opacity(
            opacity: 0.6,
            child: Icon(widget.icon, color: widget.color, size: 26),
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
