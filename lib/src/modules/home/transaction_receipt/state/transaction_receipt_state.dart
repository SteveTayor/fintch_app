class TransactionReceiptState {
  final String amount;
  final bool isCredit;
  final String reference;
  final DateTime transactionDate;
  final String senderAccountName;
  final String beneficiaryName;
  final String beneficiaryAccountLogo;
  final String senderAccountBank;
  final String senderAccountNumber;
  final String statusText;
  final String transactionType;
  final String beneficiaryBank;
  final String beneficiaryAccount;
  final String remark;
  final bool isFromHistory;
  final dynamic transactionFee;
  final String? utilityToken;
  final String? utilityUnit;
  final String? utilityMeterNumber;

  const TransactionReceiptState({
    required this.amount,
    required this.isCredit,
    required this.reference,
    required this.transactionDate,
    required this.senderAccountName,
    required this.senderAccountBank,
    required this.senderAccountNumber,
    required this.beneficiaryName,
    required this.statusText,
    required this.transactionType,
    required this.beneficiaryBank,
    required this.beneficiaryAccount,
    required this.remark,
    required this.isFromHistory,
    required this.beneficiaryAccountLogo,
    this.transactionFee,
    this.utilityToken,
    this.utilityUnit,
    this.utilityMeterNumber,
  });

  TransactionReceiptState copyWith({
    String? amount,
    bool? isCredit,
    String? reference,
    DateTime? transactionDate,
    String? beneficiaryName,
    String? statusText,
    String? transactionType,
    String? beneficiaryBank,
    String? beneficiaryAccount,
    String? remark,
    bool? isFromHistory,
    String? senderAccountBank,
    String? senderAccountName,
    String? beneficiaryAccountLogo,
    String? senderAccountNumber,
    dynamic transactionFee,
    String? utilityToken,
    String? utilityUnit,
    String? utilityMeterNumber,
  }) {
    return TransactionReceiptState(
      amount: amount ?? this.amount,
      isCredit: isCredit ?? this.isCredit,
      reference: reference ?? this.reference,
      transactionDate: transactionDate ?? this.transactionDate,
      senderAccountName: senderAccountName ?? this.senderAccountName,
      senderAccountBank: senderAccountBank ?? this.senderAccountBank,
      senderAccountNumber: senderAccountNumber ?? this.senderAccountNumber,
      beneficiaryName: beneficiaryName ?? this.beneficiaryName,
      statusText: statusText ?? this.statusText,
      transactionType: transactionType ?? this.transactionType,
      beneficiaryBank: beneficiaryBank ?? this.beneficiaryBank,
      beneficiaryAccount: beneficiaryAccount ?? this.beneficiaryAccount,
      remark: remark ?? this.remark,
      isFromHistory: isFromHistory ?? this.isFromHistory,
      beneficiaryAccountLogo:
          beneficiaryAccountLogo ?? this.beneficiaryAccountLogo,
      transactionFee: transactionFee ?? this.transactionFee,
      utilityToken: utilityToken ?? this.utilityToken,
      utilityUnit: utilityUnit ?? this.utilityUnit,
      utilityMeterNumber: utilityMeterNumber ?? this.utilityMeterNumber,
    );
  }
}
