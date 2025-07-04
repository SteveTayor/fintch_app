import 'package:flutter/foundation.dart';
import 'bill_model.dart';
import "payment_options_model.dart";

@immutable
class PayBillsState {
  final BillType? expandedType;
  final Map<BillType, List<BillProvider>> providersMap;
  final Map<String, List<PaymentOption>> productsMap;

  const PayBillsState({
    this.expandedType,
    this.providersMap = const {},
    this.productsMap = const {},
  });

  PayBillsState copyWith({
    BillType? expandedType,
    Map<BillType, List<BillProvider>>? providersMap,
    Map<String, List<PaymentOption>>? productsMap,
  }) {
    return PayBillsState(
      expandedType: expandedType ?? this.expandedType,
      providersMap: providersMap ?? this.providersMap,
      productsMap: productsMap ?? this.productsMap,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PayBillsState &&
        other.expandedType == expandedType &&
        mapEquals(other.providersMap, providersMap) &&
        mapEquals(other.productsMap, productsMap);
  }

  @override
  int get hashCode => Object.hash(expandedType, providersMap, productsMap);
}
