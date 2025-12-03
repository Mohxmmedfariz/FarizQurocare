import 'package:flutter/material.dart';
import '../../../ui_shared.dart';

class NameHeader extends StatelessWidget {
  final Animation<double> progressAnimation;

  const NameHeader({super.key, required this.progressAnimation});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          const Text(
            '1/3',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          AnimatedBuilder(
            animation: progressAnimation,
            builder: (_, __) {
              final v = progressAnimation.value.clamp(0.0, 1.0);
              return ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  height: 12,
                  width: double.infinity,
                  color: const Color(0xFFEAEAEA),
                  alignment: Alignment.centerLeft,
                  child: FractionallySizedBox(
                    widthFactor: v,
                    child: Container(
                      decoration: const BoxDecoration(
                        gradient: progressFadeGradient,
                        borderRadius: BorderRadius.all(
                          Radius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
