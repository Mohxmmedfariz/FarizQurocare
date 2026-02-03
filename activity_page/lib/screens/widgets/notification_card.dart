import 'package:flutter/material.dart';
import '../../../models/notification_data.dart';

// Import the separate card files
import 'cards/card_no1.dart';
import 'cards/card_no2.dart';
import 'cards/card_no3.dart';
import 'cards/card_no4.dart';
import 'cards/card_no5.dart'; // <--- NEW IMPORT

class NotificationCard extends StatelessWidget {
  final NotificationData data;
  const NotificationCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    // This dispatcher checks the status and returns the correct Independent Widget
    switch (data.status) {
      case "PENDING":
        return PendingCard(data: data);
      case "UPCOMING":
        return UpcomingCard(data: data);
      case "READY":
        return ReadyCard(data: data);
      case "CANCELLED":
        return CancelledCard(data: data);
      case "DOCTOR_VISIT": // <--- NEW CASE
        return HomeDoctorVisitCard(data: data);
      default:
        // Fallback to upcoming if something goes wrong
        return UpcomingCard(data: data);
    }
  }
}