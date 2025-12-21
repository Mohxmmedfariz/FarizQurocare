import 'package:flutter/material.dart';

class WelcomeContinueButton extends StatelessWidget {
  const WelcomeContinueButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 711,
      left: 230,
      child: SizedBox(
        width: 147,
        height: 47,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF23138E),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(36),
            ),
          ),
          child: const Text(
            'Continue',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
