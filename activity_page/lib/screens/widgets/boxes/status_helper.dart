import 'package:flutter/material.dart';
import 'pending_box.dart';
import 'upcoming_box.dart';
import 'ready_box.dart';
import 'cancelled_box.dart';

// This function connects the backend Status to the correct File
Widget getStatusBox(String status) {
  switch (status.toUpperCase()) {
    case 'PENDING':
      return PendingBox(text: status);
    
    case 'UPCOMING':
      return UpcomingBox(text: status);
    
    case 'READY':
      return ReadyBox(text: status);
    
    case 'CANCELLED':
      return CancelledBox(text: status);
    
    case 'DOCTOR_VISIT':
      // Doctor visits use the "Upcoming" style
      return const UpcomingBox(text: "UPCOMING");
      
    default:
      // Safety fallback
      return UpcomingBox(text: status);
  }
}