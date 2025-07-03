class BillProvider {
  final String id;
  final String name;
  final String logoPath;
  final BillType type;
  final bool isActive;

  const BillProvider({
    required this.id,
    required this.name,
    required this.logoPath,
    required this.type,
    this.isActive = true,
  });
}

enum BillType {
  airtime,
  data,
  electricity,
  cableTV,
}

// models/payment_option.dart
class PaymentOption {
  final String id;
  final String name;
  final double amount;
  final String currency;
  final String? description;

  const PaymentOption({
    required this.id,
    required this.name,
    required this.amount,
    required this.currency,
    this.description,
  });
}

// models/transaction.dart
class Transaction {
  final String id;
  final String billType;
  final double amount;
  final String currency;
  final String phoneNumber;
  final String? meterNumber;
  final String? smartCardNumber;
  final String network;
  final DateTime createdAt;
  final TransactionStatus status;

  const Transaction({
    required this.id,
    required this.billType,
    required this.amount,
    required this.currency,
    required this.phoneNumber,
    this.meterNumber,
    this.smartCardNumber,
    required this.network,
    required this.createdAt,
    required this.status,
  });
}

enum TransactionStatus {
  pending,
  successful,
  failed,
}
