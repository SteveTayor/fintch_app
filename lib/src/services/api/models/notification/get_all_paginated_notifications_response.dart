// To parse this JSON data, do
//
//     final getAllNotificationsResponse = getAllNotificationsResponseFromJson(jsonString);

import 'dart:convert';

GetAllNotificationsResponse getAllNotificationsResponseFromJson(String str) =>
    GetAllNotificationsResponse.fromJson(json.decode(str));

String getAllNotificationsResponseToJson(GetAllNotificationsResponse data) =>
    json.encode(data.toJson());

class GetAllNotificationsResponse {
  bool? error;
  String? message;
  Data? data;

  GetAllNotificationsResponse({
    this.error,
    this.message,
    this.data,
  });

  factory GetAllNotificationsResponse.fromJson(Map<String, dynamic> json) =>
      GetAllNotificationsResponse(
        error: json["error"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "error": error,
        "message": message,
        "data": data?.toJson(),
      };
}

class Data {
  List<Notification>? notifications;
  int? total;

  Data({
    this.notifications,
    this.total,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        notifications: json["notifications"] == null
            ? []
            : List<Notification>.from(
                json["notifications"]!.map((x) => Notification.fromJson(x))),
        total: json["total"],
      );

  Map<String, dynamic> toJson() => {
        "notifications": notifications == null
            ? []
            : List<dynamic>.from(notifications!.map((x) => x.toJson())),
        "total": total,
      };
}

class Notification {
  String? id;
  String? userId;
  String? title;
  String? body;
  String? type;
  Metadata? metadata;
  bool? isRead;
  dynamic readAt;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v;

  Notification({
    this.id,
    this.userId,
    this.title,
    this.body,
    this.type,
    this.metadata,
    this.isRead,
    this.readAt,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory Notification.fromJson(Map<String, dynamic> json) => Notification(
        id: json["_id"],
        userId: json["userId"],
        title: json["title"],
        body: json["body"],
        type: json["type"],
        metadata: json["metadata"] == null
            ? null
            : Metadata.fromJson(json["metadata"]),
        isRead: json["isRead"],
        readAt: json["readAt"],
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "userId": userId,
        "title": title,
        "body": body,
        "type": type,
        "metadata": metadata?.toJson(),
        "isRead": isRead,
        "readAt": readAt,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
      };
}

class Metadata {
  String? loanId;

  Metadata({
    this.loanId,
  });

  factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
        loanId: json["loanId"],
      );

  Map<String, dynamic> toJson() => {
        "loanId": loanId,
      };
}
