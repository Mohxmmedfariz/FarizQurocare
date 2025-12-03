import 'package:flutter/material.dart';

// ✅ Button gradient
const LinearGradient purpleGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [
    Color(0xFF231391),
    Color(0xFFB7B0E6),
  ],
);


// ✅ Progress fill gradient with fade
const LinearGradient progressFadeGradient = LinearGradient(
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
  colors: [
    Color(0xFF231391),
    Color(0xFFB7B0E6),
    Color(0x00231391),
  ],
  stops: [
    0.0,
    0.7,
    1.0,
  ],
);

// ✅ Page transition
Route fadeSlideRoute(Widget page) {
  return PageRouteBuilder(
    transitionDuration: const Duration(milliseconds: 250),
    pageBuilder: (_, a, __) => page,
    transitionsBuilder: (_, animation, __, child) => FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position:
            Tween(begin: const Offset(0.05, 0), end: Offset.zero).animate(animation),
        child: child,
      ),
    ),
  );
}
class FloatingGradientButton extends StatelessWidget {
  final VoidCallback onTap;
  const FloatingGradientButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 22.0, right: 18.0),
        child: GestureDetector(
          onTap: onTap,
          child: Container(
            width: 65,
            height: 65,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: purpleGradient,
            ),
            child: const Icon(
              Icons.arrow_forward,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),
      ),
    );
  }
}
