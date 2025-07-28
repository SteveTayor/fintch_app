import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../state/bill_model.dart";
import "../state/payment_options_model.dart";
import "paybills_provider.dart";

final paymentOptionsProvider = FutureProvider.autoDispose
    .family<List<PaymentOption>, BillProvider>((ref, provider) async {
  final notifier = ref.read(payBillsNotifierProvider.notifier);
  final key = "${provider.type.index}-${provider.id}";
  final cached = ref.read(payBillsNotifierProvider).productsMap[key];

  debugPrint("⏳ Fetching options for key: $key");
  if (cached != null && cached.isNotEmpty) {
    debugPrint(" Returning cached options");
    return cached;
  }

  final options = await notifier.fetchPaymentOptions(provider);
  return options;
});

// final paymentOptionsProvider =
//     Provider.family<AsyncValue<List<PaymentOption>>, BillProvider>(
//   (ref, provider) {
//     final state = ref.watch(payBillsNotifierProvider);
//     final key = _cacheKey(provider); // Use composite key
//     final products = state.productsMap[key];

//     if (products == null) {
//       ref.read(payBillsNotifierProvider.notifier).selectProvider(provider);
//       return const AsyncValue.loading();
//     }

//     return AsyncValue.data(products);
//   },
// );

/// Or,an actual FutureProvider:
// final paymentOptionsFutureProvider =
//     FutureProvider.family<List<PaymentOption>, BillProvider>(
//         (ref, provider) async {
//   // trigger a fetch (in case it wasn’t yet)
//   await ref.read(payBillsNotifierProvider.notifier).selectProvider(provider);
//   return ref.read(paymentOptionsProvider(provider));
// });
