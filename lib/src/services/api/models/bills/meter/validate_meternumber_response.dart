class ValidateMeterNumberResponse {
  final bool? error;
  final String? message;
  final Data? data;

  ValidateMeterNumberResponse({
    this.error,
    this.message,
    this.data,
  });

  factory ValidateMeterNumberResponse.fromJson(Map<String, dynamic> json) =>
      ValidateMeterNumberResponse(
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
  final Status? status;
  final String? command;
  final int? timestamp;
  final int? reference;
  final Result? result;

  Data({
    this.status,
    this.command,
    this.timestamp,
    this.reference,
    this.result,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
        status: json["status"] == null ? null : Status.fromJson(json["status"]),
        command: json["command"],
        timestamp: json["timestamp"],
        reference: json["reference"],
        result: json["result"] == null ? null : Result.fromJson(json["result"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status?.toJson(),
        "command": command,
        "timestamp": timestamp,
        "reference": reference,
        "result": result?.toJson(),
      };
}

class Result {
  final String? accountId;
  final String? accountStatus;
  final String? customerNumber;
  final String? customerName;

  Result({
    this.accountId,
    this.accountStatus,
    this.customerNumber,
    this.customerName,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        accountId: json["accountId"],
        accountStatus: json["accountStatus"],
        customerNumber: json["customerNumber"],
        customerName: json["customerName"],
      );

  Map<String, dynamic> toJson() => {
        "accountId": accountId,
        "accountStatus": accountStatus,
        "customerNumber": customerNumber,
        "customerName": customerName,
      };
}

class Status {
  final int? id;
  final String? name;
  final int? type;
  final String? typeName;

  Status({
    this.id,
    this.name,
    this.type,
    this.typeName,
  });

  factory Status.fromJson(Map<String, dynamic> json) => Status(
        id: json["id"],
        name: json["name"],
        type: json["type"],
        typeName: json["typeName"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
        "type": type,
        "typeName": typeName,
      };
}
