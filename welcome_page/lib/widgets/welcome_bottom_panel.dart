import 'package:flutter/material.dart';

class WelcomeBottomPanel extends StatelessWidget {
  const WelcomeBottomPanel({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 448,
      left: 0,
      right: 0,
      child: Container(
        width: 375,
        height: 812 - 448,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(32),
          ),
        ),
      ),
    );
  }
}
