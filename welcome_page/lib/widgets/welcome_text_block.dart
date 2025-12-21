import 'package:flutter/material.dart';

class WelcomeTextBlock extends StatelessWidget {
  const WelcomeTextBlock({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned(
          top: 479,
          left: 70,
          child: Text(
            'Welcome to',
            style: TextStyle(
              fontSize: 33,
              fontWeight: FontWeight.w700,
              color: Colors.black,
            ),
          ),
        ),
        Positioned(
          top: 510,
          left: 45,
          child: Image.asset(
            'images/logo_qurocare_wordmark.png',
            width: 222,
            height: 69,
            fit: BoxFit.contain,
          ),
        ),
      ],
    );
  }
}
