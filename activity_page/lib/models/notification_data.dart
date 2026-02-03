class NotificationData {
  final int id;
  final String title;
  final String subtitle;
  final String description;
  final String status; // PENDING, UPCOMING, READY, CANCELLED
  final String time;
  final String action;
  final String? assetImage;

  NotificationData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.description,
    required this.status,
    required this.time,
    required this.action,
    this.assetImage,
  });
}