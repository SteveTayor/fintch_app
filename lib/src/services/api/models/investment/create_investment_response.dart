// To parse this JSON data, do
//
//     final createInvestmentResponse = createInvestmentResponseFromJson(jsonString);

import 'dart:convert';

CreateInvestmentResponse createInvestmentResponseFromJson(String str) => CreateInvestmentResponse.fromJson(json.decode(str));

String createInvestmentResponseToJson(CreateInvestmentResponse data) => json.encode(data.toJson());

class CreateInvestmentResponse {
    final bool? error;
    final CreateInvestmentResponseData? data;
    final String? message;

    CreateInvestmentResponse({
        this.error,
        this.data,
        this.message,
    });

    factory CreateInvestmentResponse.fromJson(Map<String, dynamic> json) => CreateInvestmentResponse(
        error: json["error"],
        data: json["data"] == null ? null : CreateInvestmentResponseData.fromJson(json["data"]),
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "error": error,
        "data": data?.toJson(),
        "message": message,
    };
}

class CreateInvestmentResponseData {
    final InvestmentDetail? investmentDetail;
    final DebitUserNipTransfer? debitUserNipTransfer;
    final TransactionHistory? transactionHistory;

    CreateInvestmentResponseData({
        this.investmentDetail,
        this.debitUserNipTransfer,
        this.transactionHistory,
    });

    factory CreateInvestmentResponseData.fromJson(Map<String, dynamic> json) => CreateInvestmentResponseData(
        investmentDetail: json["investmentDetail"] == null ? null : InvestmentDetail.fromJson(json["investmentDetail"]),
        debitUserNipTransfer: json["debitUserNIPTransfer"] == null ? null : DebitUserNipTransfer.fromJson(json["debitUserNIPTransfer"]),
        transactionHistory: json["transactionHistory"] == null ? null : TransactionHistory.fromJson(json["transactionHistory"]),
    );

    Map<String, dynamic> toJson() => {
        "investmentDetail": investmentDetail?.toJson(),
        "debitUserNIPTransfer": debitUserNipTransfer?.toJson(),
        "transactionHistory": transactionHistory?.toJson(),
    };
}

class DebitUserNipTransfer {
    final String? message;
    final bool? error;
    final DebitUserNipTransferData? data;

    DebitUserNipTransfer({
        this.message,
        this.error,
        this.data,
    });

    factory DebitUserNipTransfer.fromJson(Map<String, dynamic> json) => DebitUserNipTransfer(
        message: json["message"],
        error: json["error"],
        data: json["data"] == null ? null : DebitUserNipTransferData.fromJson(json["data"]),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "error": error,
        "data": data?.toJson(),
    };
}

class DebitUserNipTransferData {
    final Wallet? wallet;

    DebitUserNipTransferData({
        this.wallet,
    });

    factory DebitUserNipTransferData.fromJson(Map<String, dynamic> json) => DebitUserNipTransferData(
        wallet: json["wallet"] == null ? null : Wallet.fromJson(json["wallet"]),
    );

    Map<String, dynamic> toJson() => {
        "wallet": wallet?.toJson(),
    };
}

class Wallet {
    final String? id;
    final String? fromWalletAccountNumber;
    final String? fromAccountName;
    final String? fromBankName;
    final String? toWalletAccountNumber;
    final String? toBankName;
    final String? toAccountName;
    final String? transactionType;
    final dynamic credit;
    final int? debit;
    final int? initialBalance;
    final int? finalBalance;
    final String? narration;
    final String? transactionStatus;
    final String? transactionStatusMessage;
    final int? transferFee;
    final String? reversalRequestStatus;
    final dynamic reversalRequestByAdmin;
    final dynamic reversalRequestDate;
    final dynamic reversalApprovedByAdmin;
    final dynamic reversalApprovalDate;
    final String? transactionReference;
    final String? performedBy;
    final DateTime? createdAt;
    final DateTime? updatedAt;
    final int? v;
    final Metadata? metadata;

    Wallet({
        this.id,
        this.fromWalletAccountNumber,
        this.fromAccountName,
        this.fromBankName,
        this.toWalletAccountNumber,
        this.toBankName,
        this.toAccountName,
        this.transactionType,
        this.credit,
        this.debit,
        this.initialBalance,
        this.finalBalance,
        this.narration,
        this.transactionStatus,
        this.transactionStatusMessage,
        this.transferFee,
        this.reversalRequestStatus,
        this.reversalRequestByAdmin,
        this.reversalRequestDate,
        this.reversalApprovedByAdmin,
        this.reversalApprovalDate,
        this.transactionReference,
        this.performedBy,
        this.createdAt,
        this.updatedAt,
        this.v,
        this.metadata,
    });

    factory Wallet.fromJson(Map<String, dynamic> json) => Wallet(
        id: json["_id"],
        fromWalletAccountNumber: json["fromWalletAccountNumber"],
        fromAccountName: json["fromAccountName"],
        fromBankName: json["fromBankName"],
        toWalletAccountNumber: json["toWalletAccountNumber"],
        toBankName: json["toBankName"],
        toAccountName: json["toAccountName"],
        transactionType: json["transactionType"],
        credit: json["credit"],
        debit: json["debit"],
        initialBalance: json["initialBalance"],
        finalBalance: json["finalBalance"],
        narration: json["narration"],
        transactionStatus: json["transactionStatus"],
        transactionStatusMessage: json["transactionStatusMessage"],
        transferFee: json["transferFee"],
        reversalRequestStatus: json["reversalRequestStatus"],
        reversalRequestByAdmin: json["reversalRequestByAdmin"],
        reversalRequestDate: json["reversalRequestDate"],
        reversalApprovedByAdmin: json["reversalApprovedByAdmin"],
        reversalApprovalDate: json["reversalApprovalDate"],
        transactionReference: json["transactionReference"],
        performedBy: json["performedBy"],
        createdAt: json["createdAt"] == null ? null : DateTime.parse(json["createdAt"]),
        updatedAt: json["updatedAt"] == null ? null : DateTime.parse(json["updatedAt"]),
        v: json["__v"],
        metadata: json["metadata"] == null ? null : Metadata.fromJson(json["metadata"]),
    );

    Map<String, dynamic> toJson() => {
        "_id": id,
        "fromWalletAccountNumber": fromWalletAccountNumber,
        "fromAccountName": fromAccountName,
        "fromBankName": fromBankName,
        "toWalletAccountNumber": toWalletAccountNumber,
        "toBankName": toBankName,
        "toAccountName": toAccountName,
        "transactionType": transactionType,
        "credit": credit,
        "debit": debit,
        "initialBalance": initialBalance,
        "finalBalance": finalBalance,
        "narration": narration,
        "transactionStatus": transactionStatus,
        "transactionStatusMessage": transactionStatusMessage,
        "transferFee": transferFee,
        "reversalRequestStatus": reversalRequestStatus,
        "reversalRequestByAdmin": reversalRequestByAdmin,
        "reversalRequestDate": reversalRequestDate,
        "reversalApprovedByAdmin": reversalApprovedByAdmin,
        "reversalApprovalDate": reversalApprovalDate,
        "transactionReference": transactionReference,
        "performedBy": performedBy,
        "createdAt": createdAt?.toIso8601String(),
        "updatedAt": updatedAt?.toIso8601String(),
        "__v": v,
        "metadata": metadata?.toJson(),
    };
}

class Metadata {
    final String? txnId;
    final String? sessionId;
    final String? reference;

    Metadata({
        this.txnId,
        this.sessionId,
        this.reference,
    });

    factory Metadata.fromJson(Map<String, dynamic> json) => Metadata(
        txnId: json["txnId"],
        sessionId: json["sessionId"],
        reference: json["reference"],
    );

    Map<String, dynamic> toJson() => {
        "txnId": txnId,
        "sessionId": sessionId,
        "reference": reference,
    };
}

class InvestmentDetail {
    final String? userId;
    final String? firstName;
    final String? lastName;
    final String? walletIdNumber;
    final String? investmentType;
    final String? investmentTenor;
    final int? monthlyReturn;
    final int? totalReturn;
    final double? dailyReturn;
    final int? investmentAmount;
    final String? investmentStatus;
    final String? interestRate;
    final DateTime? expectedReturnDate;
    final String? trackingId;

    InvestmentDetail({
        this.userId,
        this.firstName,
        this.lastName,
        this.walletIdNumber,
        this.investmentType,
        this.investmentTenor,
        this.monthlyReturn,
        this.totalReturn,
        this.dailyReturn,
        this.investmentAmount,
        this.investmentStatus,
        this.interestRate,
        this.expectedReturnDate,
        this.trackingId,
    });

    factory InvestmentDetail.fromJson(Map<String, dynamic> json) => InvestmentDetail(
        userId: json["userId"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        walletIdNumber: json["walletIdNumber"],
        investmentType: json["investmentType"],
        investmentTenor: json["investmentTenor"],
        monthlyReturn: json["monthlyReturn"],
        totalReturn: json["totalReturn"],
        dailyReturn: json["dailyReturn"]?.toDouble(),
        investmentAmount: json["investmentAmount"],
        investmentStatus: json["investmentStatus"],
        interestRate: json["interestRate"],
        expectedReturnDate: json["expectedReturnDate"] == null ? null : DateTime.parse(json["expectedReturnDate"]),
        trackingId: json["trackingId"],
    );

    Map<String, dynamic> toJson() => {
        "userId": userId,
        "firstName": firstName,
        "lastName": lastName,
        "walletIdNumber": walletIdNumber,
        "investmentType": investmentType,
        "investmentTenor": investmentTenor,
        "monthlyReturn": monthlyReturn,
        "totalReturn": totalReturn,
        "dailyReturn": dailyReturn,
        "investmentAmount": investmentAmount,
        "investmentStatus": investmentStatus,
        "interestRate": interestRate,
        "expectedReturnDate": expectedReturnDate?.toIso8601String(),
        "trackingId": trackingId,
    };
}

class TransactionHistory {
    final String? userId;
    final String? walletIdNumber;
    final int? initialInvestmentAmount;
    final int? finalInvestmentAmount;
    final String? investmentPlan;
    final String? description;
    final String? investmentStatus;
    final String? trackingId;

    TransactionHistory({
        this.userId,
        this.walletIdNumber,
        this.initialInvestmentAmount,
        this.finalInvestmentAmount,
        this.investmentPlan,
        this.description,
        this.investmentStatus,
        this.trackingId,
    });

    factory TransactionHistory.fromJson(Map<String, dynamic> json) => TransactionHistory(
        userId: json["userId"],
        walletIdNumber: json["walletIdNumber"],
        initialInvestmentAmount: json["initialInvestmentAmount"],
        finalInvestmentAmount: json["finalInvestmentAmount"],
        investmentPlan: json["investmentPlan"],
        description: json["description"],
        investmentStatus: json["investmentStatus"],
        trackingId: json["trackingId"],
    );

    Map<String, dynamic> toJson() => {
        "userId": userId,
        "walletIdNumber": walletIdNumber,
        "initialInvestmentAmount": initialInvestmentAmount,
        "finalInvestmentAmount": finalInvestmentAmount,
        "investmentPlan": investmentPlan,
        "description": description,
        "investmentStatus": investmentStatus,
        "trackingId": trackingId,
    };
}
