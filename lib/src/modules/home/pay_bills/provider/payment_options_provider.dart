import "package:flutter_riverpod/flutter_riverpod.dart";

import "../state/bill_model.dart";

final paymentOptionsProvider =
    FutureProvider.family<List<PaymentOption>, String>((ref, providerId) async {
  await Future.delayed(Duration(seconds: 1));

  // Mock data based on provider
  switch (providerId) {
    case 'mtn':
    case 'glo':
    case 'airtel':
    case 'etisalat':
      return [
        PaymentOption(id: '100', name: '₦100', amount: 100, currency: 'NGN'),
        PaymentOption(id: '200', name: '₦200', amount: 200, currency: 'NGN'),
        PaymentOption(id: '300', name: '₦300', amount: 300, currency: 'NGN'),
        PaymentOption(id: '500', name: '₦500', amount: 500, currency: 'NGN'),
        PaymentOption(
            id: '1000', name: '₦1,000', amount: 1000, currency: 'NGN'),
        PaymentOption(
            id: '2000', name: '₦2,000', amount: 2000, currency: 'NGN'),
      ];
    case 'gotv':
      return [
        PaymentOption(
            id: 'gotv_smallie',
            name: 'GOtv Smallie',
            amount: 1300,
            currency: 'NGN'),
        PaymentOption(
            id: 'gotv_jinja',
            name: 'GOtv Jinja',
            amount: 2700,
            currency: 'NGN'),
        PaymentOption(
            id: 'gotv_jolli',
            name: 'GOtv Jolli',
            amount: 4850,
            currency: 'NGN'),
        PaymentOption(
            id: 'gotv_max', name: 'GOtv Max', amount: 7200, currency: 'NGN'),
        PaymentOption(
            id: 'gotv_supa', name: 'GOtv Supa', amount: 12000, currency: 'NGN'),
      ];
    default:
      return [];
  }
});
