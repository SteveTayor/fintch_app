// To parse this JSON data, do
//
//     final getNotificationByIdResponse = getNotificationByIdResponseFromJson(jsonString);

import 'dart:convert';

GetNotificationByIdResponse getNotificationByIdResponseFromJson(String str) =>
    GetNotificationByIdResponse.fromJson(json.decode(str));

String getNotificationByIdResponseToJson(GetNotificationByIdResponse data) =>
    json.encode(data.toJson());

class GetNotificationByIdResponse {
  bool? error;
  String? message;
  Data? data;

  GetNotificationByIdResponse({
    this.error,
    this.message,
    this.data,
  });

  factory GetNotificationByIdResponse.fromJson(Map<String, dynamic> json) =>
      GetNotificationByIdResponse(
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
  String? userId;
  String? title;
  String? body;
  String? type;
  Metadata? metadata;
  bool? isRead;
  dynamic readAt;
  DateTime? createdAt;
  DateTime? updatedAt;

  Data({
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
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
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
