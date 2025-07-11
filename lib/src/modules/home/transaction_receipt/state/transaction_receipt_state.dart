class TransactionReceiptState {
  final String amount;
  final bool isCredit;
  final String reference;
  final DateTime transactionDate;
  final String fromAccountName;
  final String beneficiaryName;
  final String statusText;
  final String transactionType;
  final String beneficiaryBank;
  final String beneficiaryAccount;
  final String remark;
  final bool isFromHistory;

  const TransactionReceiptState({
    required this.amount,
    required this.isCredit,
    required this.reference,
    required this.transactionDate,
    required this.fromAccountName,
    required this.beneficiaryName,
    required this.statusText,
    required this.transactionType,
    required this.beneficiaryBank,
    required this.beneficiaryAccount,
    required this.remark,
    required this.isFromHistory,
  });

  TransactionReceiptState copyWith({
    String? amount,
    bool? isCredit,
    String? reference,
    DateTime? transactionDate,
    String? fromAccountName,
    String? beneficiaryName,
    String? statusText,
    String? transactionType,
    String? beneficiaryBank,
    String? beneficiaryAccount,
    String? remark,
    bool? isFromHistory,
  }) {
    return TransactionReceiptState(
      amount: amount ?? this.amount,
      isCredit: isCredit ?? this.isCredit,
      reference: reference ?? this.reference,
      transactionDate: transactionDate ?? this.transactionDate,
      fromAccountName: fromAccountName ?? this.fromAccountName,
      beneficiaryName: beneficiaryName ?? this.beneficiaryName,
      statusText: statusText ?? this.statusText,
      transactionType: transactionType ?? this.transactionType,
      beneficiaryBank: beneficiaryBank ?? this.beneficiaryBank,
      beneficiaryAccount: beneficiaryAccount ?? this.beneficiaryAccount,
      remark: remark ?? this.remark,
      isFromHistory: isFromHistory ?? this.isFromHistory,
    );
  }
}
