import 'package:flutter/material.dart';

class WelcomeHeaderLogo extends StatelessWidget {
  const WelcomeHeaderLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 41,
      left: 123,
      child: Image.asset(
        'images/logo_qurocare_top.png',
        width: 182,
        height: 63,
        fit: BoxFit.contain,
      ),
    );
  }
}
