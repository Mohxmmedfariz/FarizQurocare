import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../models/notification_data.dart';
import '../boxes/status_helper.dart'; 

class PendingCard extends StatelessWidget {
  final NotificationData data;
  const PendingCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.black.withOpacity(.07), width: 1),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(data.assetImage!, width: 32, height: 32),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // --- FIX: Scales text to fit one line without overflow ---
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown, 
                            alignment: Alignment.centerLeft,
                            child: Text(
                              data.title, 
                              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, height: 1.1)
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        getStatusBox(data.status),
                      ],
                    ),
                    if (data.subtitle.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(data.subtitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                    ],
                    if (data.description.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(data.description, style: TextStyle(fontSize: 16.5, height: 1.35, fontWeight: FontWeight.w500, color: Colors.black.withOpacity(0.66))),
                    ],
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const SizedBox(width: 48),
              GestureDetector(
                onTap: () {
                  HapticFeedback.mediumImpact();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 9),
                  decoration: BoxDecoration(
                    color: const Color(0xFF251494),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Text(data.action, style: const TextStyle(fontSize: 14, color: Colors.white, fontWeight: FontWeight.w700)),
                ),
              ),
              const Spacer(),
              Text(data.time, style: TextStyle(fontSize: 13, color: Colors.black.withOpacity(.45), fontWeight: FontWeight.w600)),
            ],
          )
        ],
      ),
    );
  }
}