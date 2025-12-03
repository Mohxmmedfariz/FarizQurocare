import 'package:flutter/material.dart';

class NameTitle extends StatelessWidget {
  const NameTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: const [
        Expanded(
          child: Text(
            'Hey! What do Quro call you?😊',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}
