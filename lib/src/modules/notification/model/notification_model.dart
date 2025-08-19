import "package:equatable/equatable.dart";

class NotificationModel extends Equatable {
  final String id;
  final String userId;
  final String title;
  final String body;
  final String? type;
  final Map<String, dynamic>? metadata;
  final bool read;
  final DateTime? readAt;
  final DateTime timestamp;

  const NotificationModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    this.type,
    this.metadata,
    required this.read,
    this.readAt,
    required this.timestamp,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    return NotificationModel(
      id: json["_id"] as String,
      userId: json["userId"] as String,
      title: json["title"] as String,
      body: json["body"] as String,
      type: json["type"] as String?,
      metadata: json["metadata"] as Map<String, dynamic>?,
      read: json["isRead"] as bool,
      readAt: json["readAt"] != null ? DateTime.parse(json["readAt"]) : null,
      timestamp: DateTime.parse(json["createdAt"] as String),
    );
  }

  /// ✅ Add this
  NotificationModel copyWith({
    String? id,
    String? userId,
    String? title,
    String? body,
    String? type,
    Map<String, dynamic>? metadata,
    bool? read,
    DateTime? readAt,
    DateTime? timestamp,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      type: type ?? this.type,
      metadata: metadata ?? this.metadata,
      read: read ?? this.read,
      readAt: readAt ?? this.readAt,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  List<Object?> get props =>
      [id, userId, title, body, type, metadata, read, readAt, timestamp];
}
