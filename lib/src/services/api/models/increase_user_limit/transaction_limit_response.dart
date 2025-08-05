class IncreaseUserTransactionLimitResponse {
  final String userId;
  final String walletAccountNumber;
  final int dailyTransactionLimit;
  final int transactionLimit;
  final String kycStatus;
  final String limitApprovalStatus;
  final String limitIncreaseStatus;
  final String createdAt;
  final String updatedAt;

  IncreaseUserTransactionLimitResponse({
    required this.userId,
    required this.walletAccountNumber,
    required this.dailyTransactionLimit,
    required this.transactionLimit,
    required this.kycStatus,
    required this.limitApprovalStatus,
    required this.limitIncreaseStatus,
    required this.createdAt,
    required this.updatedAt,
  });

  factory IncreaseUserTransactionLimitResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return IncreaseUserTransactionLimitResponse(
      userId: json["userId"] ?? '',
      walletAccountNumber: json["walletAccountNumber"] ?? '',
      dailyTransactionLimit: json["dailyTransactionLimit"] ?? 0,
      transactionLimit: json["transactionLimit"] ?? 0,
      kycStatus: json["kycStatus"] ?? '',
      limitApprovalStatus: json["limitApprovalStatus"] ?? '',
      limitIncreaseStatus: json["limitIncreaseStatus"] ?? '',
      createdAt: json["created_at"] ?? '',
      updatedAt: json["updated_at"] ?? '',
    );
  }
}
