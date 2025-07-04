// state/bill_model.dart

enum BillType {
  airtime,
  data,
  electricity,
  cableTV,
}

class BillProvider {
  final String id;
  final String name;
  final String description;
  final String logoPath;
  final BillType type;

  /// Required for fetching bill products
  final String productTypeId;
  final String productCategoryId;

  /// Optional flags for prepaid/postpaid distinction
  final bool? isPrepaid;
  final bool? isPostpaid;

  const BillProvider({
    required this.id,
    required this.name,
    required this.description,
    required this.logoPath,
    required this.type,
    required this.productTypeId,
    required this.productCategoryId,
    this.isPrepaid,
    this.isPostpaid,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is BillProvider &&
        other.id == id &&
        other.name == name &&
        other.description == description &&
        other.logoPath == logoPath &&
        other.type == type &&
        other.productTypeId == productTypeId &&
        other.productCategoryId == productCategoryId &&
        other.isPrepaid == isPrepaid &&
        other.isPostpaid == isPostpaid;
  }

  @override
  int get hashCode => Object.hash(
        id,
        name,
        description,
        logoPath,
        type,
        productTypeId,
        productCategoryId,
        isPrepaid,
        isPostpaid,
      );
}
