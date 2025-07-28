class NotificationModel {
  final String id;
  final String type;
  final String title;
  final String body;
  final DateTime timestamp;
  final bool read;

  NotificationModel({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.timestamp,
    required this.read,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      NotificationModel(
        id: json["id"],
        type: json["type"],
        title: json["title"],
        body: json["body"],
        timestamp: DateTime.parse(json["timestamp"]),
        read: json["read"] as bool,
      );
}
