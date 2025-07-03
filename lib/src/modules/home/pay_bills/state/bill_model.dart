class BillProvider {
  final String id;
  final String name;
  final String logoPath;
  final BillType type;
  final bool isActive;
  final bool? isPrepaid;
  final bool? isPostpaid;

  const BillProvider(
      {required this.id,
      required this.name,
      required this.logoPath,
      required this.type,
      this.isActive = false,
      this.isPostpaid,
      this.isPrepaid});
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
  final bool requiresValidation;
  final bool allowCustomAmount;
  final String? iconUrl;

  PaymentOption({
    required this.id,
    required this.name,
    required this.currency,
    required this.amount,
    this.description,
    this.requiresValidation = false,
    this.allowCustomAmount = false,
    this.iconUrl,
  });

  factory PaymentOption.fromJson(Map<String, dynamic> json) {
    return PaymentOption(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      currency: json['currency'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      description: json['description'],
      requiresValidation: json['requires_validation'] ?? false,
      allowCustomAmount: json['allow_custom_amount'] ?? false,
      iconUrl: json['icon_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'amount': amount,
      'currency': currency,
      'description': description,
      'requires_validation': requiresValidation,
      'allow_custom_amount': allowCustomAmount,
      'icon_url': iconUrl,
    };
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PaymentOption &&
        other.id == id &&
        other.name == name &&
        other.amount == amount &&
        other.currency == currency &&
        other.description == description &&
        other.requiresValidation == requiresValidation &&
        other.allowCustomAmount == allowCustomAmount &&
        other.iconUrl == iconUrl;
  }

  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      amount,
      currency,
      description,
      requiresValidation,
      allowCustomAmount,
      iconUrl,
    );
  }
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
