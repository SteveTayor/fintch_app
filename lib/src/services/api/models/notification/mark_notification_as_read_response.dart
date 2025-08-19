// To parse this JSON data, do
//
//     final markNotificationAsReadResponse = markNotificationAsReadResponseFromJson(jsonString);

import 'dart:convert';

MarkNotificationAsReadResponse markNotificationAsReadResponseFromJson(
        String str) =>
    MarkNotificationAsReadResponse.fromJson(json.decode(str));

String markNotificationAsReadResponseToJson(
        MarkNotificationAsReadResponse data) =>
    json.encode(data.toJson());

class MarkNotificationAsReadResponse {
  bool? error;
  String? message;
  Data? data;

  MarkNotificationAsReadResponse({
    this.error,
    this.message,
    this.data,
  });

  factory MarkNotificationAsReadResponse.fromJson(Map<String, dynamic> json) =>
      MarkNotificationAsReadResponse(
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
  String? id;
  bool? isRead;
  DateTime? readAt;
  String? userId;
  String? title;
  String? body;
  String? type;
  Metadata? metadata;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
    this.id,
    this.isRead,
    this.readAt,
    this.userId,
    this.title,
    this.body,
    this.type,
    this.metadata,
    this.createdAt,
    this.updatedAt,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        id: json["_id"],
        isRead: json["isRead"],
        readAt: json["readAt"] == null ? null : DateTime.parse(json["readAt"]),
        userId: json["userId"],
        title: json["title"],
        body: json["body"],
        type: json["type"],
        metadata: json["metadata"] == null
            ? null
            : Metadata.fromJson(json["metadata"]),
        createdAt: json["createdAt"] == null
            ? null
            : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null
            ? null
            : DateTime.parse(json["updatedAt"]),
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "isRead": isRead,
        "readAt": readAt?.toIso8601String(),
        "userId": userId,
        "title": title,
        "body": body,
        "type": type,
        "metadata": metadata?.toJson(),
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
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
