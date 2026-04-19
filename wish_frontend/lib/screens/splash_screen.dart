import 'dart:async';
import 'package:flutter/material.dart';

import 'login_page.dart';
import '../utils/colors.dart';
import '../animations/diagonal_clipper.dart';
import '../widgets/fairy_particles.dart';
import '../widgets/floating_emotion_icon.dart';

class SplashScreen extends StatefulWidget {
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fade;

  final List<_Emotion> icons = [
    _Emotion(Icons.auto_awesome, Colors.amber), // wish
    _Emotion(Icons.nightlight_round, Colors.blue), // dream
    _Emotion(Icons.local_fire_department, Colors.red), // horror
    _Emotion(Icons.menu_book, Colors.green), // story
    _Emotion(Icons.emoji_emotions, Colors.pink), // motivation
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 3),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    _controller.forward();

    Timer(Duration(seconds: 5), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => LoginPage()),
        );
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FadeTransition(
        opacity: _fade,
        child: Stack(
          children: [
            // 🌞 LIGHT SIDE
            ClipPath(
              clipper: DiagonalClipper(),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
                  ),
                ),
              ),
            ),

            // 🌙 DARK SIDE
            ClipPath(
              clipper: DiagonalClipperReverse(),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0B0B1A), Color(0xFF1B1B3A)],
                  ),
                ),
              ),
            ),

            // 🧚 FAIRY PARTICLES
            Positioned.fill(child: IgnorePointer(child: FairyParticles())),

            // 🌟 FLOATING ICONS (FIXED - INSIDE STACK)
            ...icons.asMap().entries.map((e) {
              return FloatingEmotionIcon(
                icon: e.value.icon,
                color: e.value.color,
                delay: e.key * 0.5,
              );
            }).toList(),

            // ✨ CENTER CONTENT
            Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Colors.purpleAccent.withOpacity(0.3),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),

                  Icon(Icons.auto_awesome, size: 90, color: Colors.amber),

                  SizedBox(height: 15),

                  ShaderMask(
                    shaderCallback: (bounds) {
                      return LinearGradient(
                        colors: [
                          Colors.pinkAccent,
                          Colors.purpleAccent,
                          Colors.blueAccent,
                        ],
                      ).createShader(bounds);
                    },
                    child: Text(
                      "Wish • Dream • Story",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  SizedBox(height: 10),

                  Text(
                    "Write your emotions into the world ✨",
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Emotion {
  final IconData icon;
  final Color color;

  _Emotion(this.icon, this.color);
}
