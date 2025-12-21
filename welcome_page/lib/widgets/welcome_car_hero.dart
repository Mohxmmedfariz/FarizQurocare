import 'dart:math' as math;
import 'package:flutter/material.dart';

class WelcomeCarHero extends StatelessWidget {
  const WelcomeCarHero({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: -250,
          left: 10,
          child: Transform.rotate(
            angle: -15 * math.pi / 180,
            child: Container(
              width: 700,
              height: 700,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xFF23138E),
                    Color(0xFF8171EE),
                  ],
                  stops: [
                    0.5769,
                    1.0,
                  ],
                ),
                borderRadius: BorderRadius.circular(345),
              ),
            ),
          ),
        ),
        Positioned(
          top: 278,
          left: 85,
          child: Transform.rotate(
            angle: 29 * math.pi / 180,
            child: Image.asset(
              'images/welcome_car.png',
              width: 260,
              fit: BoxFit.contain,
            ),
          ),
        ),
      ],
    );
  }
}
