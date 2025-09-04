import "dart:developer";

import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/bills/airtime_topup/airtime_provider_request.dart";
import "../../../../services/api/models/bills/cabletv/cabletv_provider_response.dart";
import "../../../../services/api/models/bills/cabletv/cabletv_request.dart";
import "../../../../services/api/models/bills/electricity/electricity_provider_request.dart";
import "../../../../services/api/models/bills/mobile_data/mobile_data_provider_request.dart";
import "../../../../services/api/models/bills/provider_product_request.dart";
import "../state/bill_model.dart";
import "../state/paybills_state.dart";
import "../state/payment_options_model.dart";

final payBillsNotifierProvider =
    StateNotifierProvider<PayBillsNotifier, PayBillsState>(
  (ref) => PayBillsNotifier(ref.read(apiServiceProvider)),
);

class PayBillsNotifier extends StateNotifier<PayBillsState> {
  final ApiService _api;

  PayBillsNotifier(this._api) : super(const PayBillsState()) {
    preloadAllProviders();
  }

  /// Fetch each category exactly once, in sequence
  Future<void> preloadAllProviders() async {
    for (final type in BillType.values) {
      await expandSection(type);
    }
  }

  Future<void> refreshProviders() async {
    log("Refreshing providers");
    state = state.copyWith(
      providersMap: {},
    );
    await preloadAllProviders();
    log("Providers refreshed");
  }

  void reset() {
    state = const PayBillsState();
  }

  String _cacheKey(BillProvider p) => "${p.type.index}-${p.id}";
  Future<void> expandSection(BillType type) async {
    debugPrint("» expandSection($type) called");
    final isExpanded = state.expandedType == type;
    if (isExpanded) {
      debugPrint("  • Already expanded, collapsing");
      state = state.copyWith();
      return;
    }
    debugPrint("  • Expanding $type");
    state = state.copyWith(expandedType: type);

    final alreadyFetched = state.providersMap.containsKey(type);
    debugPrint("  • alreadyFetched? $alreadyFetched");
    if (alreadyFetched) return;

    debugPrint("  • Fetching providers for $type...");
    if (!state.providersMap.containsKey(type)) {
      List<BillProvider> providers = [];
      try {
        switch (type) {
          case BillType.airtime:
            final resp = await _api.fetchAirtimeProviders(
              AirtimeProviderRequest(
                command: "getOperators",
                version: "5",
                country: "NG",
                productType: "1",
                productCategory: "1.0", // Specific to airtime
              ),
            );
            debugPrint(
              "    ↳ API returned ${resp.data?.result?.length ?? 0} airtime items",
            );
            providers =
                resp.data?.result?.values.map(_convertAirtimeResult).toList() ??
                    [];
            break;
          case BillType.data:
            final resp = await _api.fetchMobileDataProvider(
              MobileDataProviderRequest(
                command: "getOperators",
                version: "5",
                country: "NG",
                productType: "4",
                productCategory: "4.0", // Specific to data
              ),
            );
            debugPrint(
              "    ↳ API returned ${resp.data?.result?.length ?? 0} data items",
            );
            providers = resp.data?.result?.values
                    .map((r) => _convertGenericResult(r, BillType.data))
                    .toList() ??
                [];
            break;
          case BillType.electricity:
            final resp = await _api.fetchElectricityProviders(
              ElectricityProviderRequest(
                command: "getOperators",
                version: "5",
                country: "NG",
                productCategory: "8.1",
              ),
            );
            debugPrint(
              "    ↳ API returned ${resp.data?.result?.length ?? 0} electricity items",
            );
            providers = resp.data?.result?.values
                    .map((r) => _convertGenericResult(r, BillType.electricity))
                    .toList() ??
                [];
            break;
          case BillType.cableTV:
            final resp = await _api.fetchCableTvProviders(
              CableTvProviderRequest(
                command: "getOperators",
                version: "5",
                country: "NG",
                productCategory: "7.0",
              ),
            );
            debugPrint(
              "    ↳ API returned ${resp.data?.result?.length ?? 0} cableTV items",
            );
            providers = resp.data?.result?.values
                    .map((r) => _convertGenericResult(r, BillType.cableTV))
                    .toList() ??
                [];
            break;
        }
      } catch (e, st) {
        debugPrint("    ⚠️ Error fetching $type: $e");
        debugPrint("$st");
      }
      debugPrint("  • Caching ${providers.length} $type providers");
      state = state.copyWith(
        providersMap: {...state.providersMap, type: providers},
      );
    }
  }

  Future<void> selectProvider(BillProvider provider) async {
    debugPrint("» selectProvider(${provider.id}) called");
    final key = _cacheKey(provider);
    if (state.productsMap.containsKey(key)) return;
    final already = state.productsMap.containsKey(key);
    debugPrint("  • already loaded? $already");
    if (already) return;

    debugPrint("  • Fetching products for provider ${provider.id}");
    if (!state.productsMap.containsKey(provider.id)) {
      try {
        final operatorId = num.tryParse(provider.id) ?? 0;
        String productCategory = _getCorrectProductCategory(provider.type);
        final resp = await _api.fetchAllProductProvider(
          ProviderProductRequest(
            command: "getOperatorProducts",
            version: "5",
            providerProductRequestOperator: operatorId,
            productCategory: productCategory,
          ),
        );
        final prods = resp.data?.result?.products;
        final curr = resp.data?.result?.currency?.user ?? "NGN";
        if (prods == null) {
          debugPrint("    ⚠️ No products found for operator ${provider.id}");
          state = state
              .copyWith(productsMap: {...state.productsMap, provider.id: []});
          return;
        }

        final products = prods.values.map((p) {
          final isRange = p.priceType == "range";
          final amt = isRange
              ? double.tryParse(p.price?.min?.user ?? "0") ?? 0.0
              : double.tryParse(p.price?.user ?? "0") ?? 0.0;
          return PaymentOption(
            id: p.id ?? "",
            name: p.name ?? "",
            amount: amt,
            currency: curr,
            requiresValidation: provider.type == BillType.electricity ||
                provider.type == BillType.cableTV,
            allowCustomAmount: isRange ||
                (provider.type == BillType.airtime ||
                    provider.type == BillType.electricity),
          );
        }).toList();

        debugPrint("    ↳ API returned ${products.length} products");
        state = state.copyWith(
          productsMap: {...state.productsMap, provider.id: products},
        );
      } catch (e, st) {
        debugPrint("    ⚠️ Error fetching products for ${provider.id}: $e");
        debugPrint("$st");
        state = state
            .copyWith(productsMap: {...state.productsMap, provider.id: []});
      }
    }
  }

  String _getCorrectProductCategory(BillType type) {
    switch (type) {
      case BillType.airtime:
        return "1.0"; // Mobile Top Up
      case BillType.data:
        return "4.0"; // Mobile Data
      case BillType.electricity:
        return "8.1"; // Electricity
      case BillType.cableTV:
        return "7.0"; // Cable TV
      default:
        return "1.0"; // Default to airtime
    }
  }

  Future<List<PaymentOption>> fetchPaymentOptions(BillProvider provider) async {
    final key = _cacheKey(provider);
    if (state.productsMap.containsKey(key) &&
        state.productsMap[key]!.isNotEmpty) {
      return state.productsMap[key]!;
    }
    int retryCount = 0;
    const maxRetries = 3;

    while (retryCount < maxRetries) {
      try {
        final operatorId = num.tryParse(provider.id) ?? 0;
        final productCategory = _getCorrectProductCategory(provider.type);
        final resp = await _api.fetchAllProductProvider(
          ProviderProductRequest(
            command: "getOperatorProducts",
            version: "5",
            providerProductRequestOperator: operatorId,
            productCategory: productCategory,
          ),
        );

        debugPrint("👀 Raw response: ${resp.toJson()}");

        final productsRaw = resp.data?.result?.products;
        final currency = resp.data?.result?.currency?.user ?? "NGN";

        if (productsRaw == null) {
          debugPrint("⚠️ No products found for operator ${provider.id}");
          return [];
        }

        final products = productsRaw.values
            .map((p) {
              try {
                final isRange = p.priceType == "range";
                double amount = 0;

                if (isRange && p.price?.min?.user != null) {
                  amount = double.tryParse(p.price!.min!.user!) ?? 0.0;
                } else if (p.price?.user != null) {
                  amount = double.tryParse(p.price!.user!) ?? 0.0;
                }

                debugPrint(
                  "🟢 Mapped product: ${p.name} → ₦$amount (${p.priceType})",
                );

                return PaymentOption(
                  id: p.id ?? "",
                  name: p.name ?? "",
                  amount: amount,
                  currency: currency,
                  requiresValidation: provider.type == BillType.electricity ||
                      provider.type == BillType.cableTV,
                  allowCustomAmount: isRange ||
                      (provider.type == BillType.airtime ||
                          provider.type == BillType.data ||
                          provider.type == BillType.electricity),
                );
              } catch (_) {
                return null;
              }
            })
            .whereType<PaymentOption>()
            .toList();

        if (products.isNotEmpty) {
          state = state
              .copyWith(productsMap: {...state.productsMap, key: products});
        }
        return products;
      } on DioException catch (e, st) {
        debugPrint(
          "⚠️ DioError in fetchPaymentOptions for ${provider.id}: ${e.message} (Status: ${e.response?.statusCode})",
        );
        debugPrint("$st");

        if (e.response?.statusCode == 429 && retryCount < maxRetries - 1) {
          retryCount++;
          debugPrint(
            "Retrying in ${retryCount * 1000}ms (Attempt $retryCount)",
          );
          await Future.delayed(Duration(milliseconds: retryCount * 1000));
          continue;
        } else if (e.type == DioExceptionType.connectionTimeout ||
            e.type == DioExceptionType.connectionError) {
          if (retryCount < maxRetries - 1) {
            retryCount++;
            debugPrint("Retrying due to network issue (Attempt $retryCount)");
            await Future.delayed(Duration(milliseconds: retryCount * 1000));
            continue;
          }
        }
        debugPrint("⚠️ Max retries reached or non-retryable error: $e");
        return [];
      } catch (e, st) {
        debugPrint("⚠️ Unexpected error in fetchPaymentOptions: $e");
        debugPrint("$st");
        return [];
      }
    }
    showErrorText("Too many requests! Try again later");
    // state = state.copyWith(productsMap: {...state.productsMap, key: []});
    debugPrint("⚠️ All retries failed for ${provider.id}");
    return [];
  }

  BillProvider _convertAirtimeResult(dynamic r) {
    debugPrint("      • mapping airtime result id=${r.id}, name=${r.name}");
    String logo = AppAssets.airtimePurchase;
    final name = r.name?.toLowerCase() ?? "";
    if (name.contains("mtn")) {
      logo = AppAssets.mtn;
    } else if (name.contains("airtel"))
      logo = AppAssets.airtel;
    else if (name.contains("glo"))
      logo = AppAssets.glo;
    else if (name.contains("9mobile"))
      logo = AppAssets.a9mobile;
    else if (name.contains("smile"))
      logo = AppAssets.smile;
    else if (name.contains("spectranet")) logo = AppAssets.spectranet;

    final categories = r.productCategories ?? [];
    final firstCategory = categories.isNotEmpty ? categories.first : "1.0";

    return BillProvider(
      id: r.id!,
      name: r.name!,
      logoPath: logo,
      type: BillType.airtime,
      description: "",
      productTypeId: r.productType?.id ?? "",
      productCategoryId: firstCategory,
    );
  }

  BillProvider _convertGenericResult(dynamic r, BillType type) {
    debugPrint("      • mapping $type result id=${r.id}, name=${r.name}");
    String logo;
    switch (type) {
      case BillType.data:
        logo = AppAssets.databundlePurchase;
        final name = r.name?.toLowerCase() ?? "";
        if (name.contains("mtn")) {
          logo = AppAssets.mtn;
        } else if (name.contains("airtel"))
          logo = AppAssets.airtel;
        else if (name.contains("glo"))
          logo = AppAssets.glo;
        else if (name.contains("9mobile"))
          logo = AppAssets.a9mobile;
        else if (name.contains("smile"))
          logo = AppAssets.smile;
        else if (name.contains("spectranet"))
          logo = AppAssets.spectranet;
        else if (name.contains("showmax")) logo = AppAssets.showmax;
        break;
      case BillType.electricity:
        logo = AppAssets.electricityPurchase;
        final name = r.name?.toLowerCase() ?? "";
        if (name.contains("prepaid")) {
          logo = AppAssets.prepaid;
        } else if (name.contains("postpaid")) logo = AppAssets.postpaid;
        break;
      case BillType.cableTV:
        logo = AppAssets.cabletvPurchase;
        final name = r.name?.toLowerCase() ?? "";
        if (name.contains("gotv")) {
          logo = AppAssets.gotv;
        } else if (name.contains("dstv")) logo = AppAssets.dstv;
        break;
      default:
        logo = AppAssets.airtimePurchase;
    }

    String productCategoryId = _getCorrectProductCategory(type);

    final productTypeId = (r.productType is ProductType)
        ? (r.productType as ProductType).id ?? ""
        : r.productType?.toString() ?? "";

    return BillProvider(
      id: r.id!,
      name: r.name!,
      logoPath: logo,
      type: type,
      description: r.name!,
      productTypeId: productTypeId,
      productCategoryId: productCategoryId,
    );
  }
}

// final billPaymentProvider =
//     StateNotifierProvider<BillPaymentNotifier, BillPaymentState>((ref) {
//   return BillPaymentNotifier();
// });

// class BillPaymentNotifier extends StateNotifier<BillPaymentState> {
//   BillPaymentNotifier() : super(const BillPaymentState());

//   void selectProvider(BillProvider provider) {
//     state = state.copyWith(selectedProvider: provider);
//   }

//   void selectPaymentOption(PaymentOption option) {
//     state = state.copyWith(selectedPaymentOption: option);
//   }

//   void updatePhoneNumber(String phoneNumber) {
//     state = state.copyWith(phoneNumber: phoneNumber);
//   }

//   void updateMeterNumber(String meterNumber) {
//     state = state.copyWith(meterNumber: meterNumber);
//   }

//   void updateSmartCardNumber(String smartCardNumber) {
//     state = state.copyWith(smartCardNumber: smartCardNumber);
//   }

//   void updateCustomAmount(double amount) {
//     state = state.copyWith(customAmount: amount);
//   }

//   Future<bool> validateMeter() async {
//     state = state.copyWith(isProcessing: true);

//     // Simulate API call
//     await Future.delayed(const Duration(seconds: 2));

//     if (state.meterNumber.isEmpty) {
//       state = state.copyWith(
//         isProcessing: false,
//         error: 'Please enter meter number',
//       );
//       return false;
//     }

//     state = state.copyWith(isProcessing: false, error: null);
//     return true;
//   }

//   Future<bool> validateSmartCard() async {
//     state = state.copyWith(isProcessing: true);

//     // Simulate API call
//     await Future.delayed(const Duration(seconds: 2));

//     if (state.smartCardNumber.isEmpty) {
//       state = state.copyWith(
//         isProcessing: false,
//         error: 'Please enter smart card number',
//       );
//       return false;
//     }

//     state = state.copyWith(isProcessing: false, error: null);
//     return true;
//   }

//   Future<Transaction?> processPayment() async {
//     state = state.copyWith(isProcessing: true);

//     await Future.delayed(const Duration(seconds: 3));

//     final transaction = Transaction(
//       id: DateTime.now().millisecondsSinceEpoch.toString(),
//       billType: state.selectedProvider!.name,
//       amount: state.selectedPaymentOption?.amount ?? state.customAmount,
//       currency: 'NGN',
//       phoneNumber: state.phoneNumber,
//       meterNumber: state.meterNumber.isEmpty ? null : state.meterNumber,
//       smartCardNumber:
//           state.smartCardNumber.isEmpty ? null : state.smartCardNumber,
//       network: state.selectedProvider!.name,
//       createdAt: DateTime.now(),
//       status: TransactionStatus.successful,
//     );

//     state = state.copyWith(isProcessing: false);
//     return transaction;
//   }

//   void reset() {
//     state = const BillPaymentState();
//   }
// }
