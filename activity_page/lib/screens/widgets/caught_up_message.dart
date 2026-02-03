import 'package:flutter/material.dart';

class CaughtUpMessage extends StatelessWidget {
  const CaughtUpMessage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(Icons.check_circle_rounded,
            size: 36, color: Colors.grey.withOpacity(.4)),
        const SizedBox(height: 6),
        Text(
          "You're all caught up",
          style: TextStyle(
            fontSize: 14,
            color: Colors.black.withOpacity(.5),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}