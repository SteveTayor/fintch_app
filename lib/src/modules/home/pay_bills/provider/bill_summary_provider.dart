import "dart:async";

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import '../../../../reuseable/utils/show_text.dart';
import '../../../../services/api/api_service.dart';
import "../../../../services/api/models/bills/airtime_topup/purchase_airtime_request.dart";
import "../../../../services/api/models/bills/airtime_topup/purchase_airtime_response.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../invest/lend_with_tradelenda/lend_with_tradelenda/component/investment_summary_pin.dart";
import "../../home/providers/home_provider.dart";
import "../../transfer_summary/views/bottom_sheets/pin_bottom_sheet.dart";
import '../state/bill_model.dart';
import "../state/bill_summary_state.dart";
import "../state/payment_options_model.dart";
import "../views/components/bill_pin_bottomsheet.dart";
import "../views/components/transaction_success_screen.dart";

final billingSummaryProvider = StateNotifierProvider.autoDispose
    .family<BillingSummaryNotifier, BillingSummaryState, String>(
  (ref, providerId) => BillingSummaryNotifier(
    ref.watch(apiServiceProvider),
    providerId,
    ref,
  ),
);

class BillingSummaryNotifier extends StateNotifier<BillingSummaryState> {
  final ApiService _apiService;
  final String _providerId;
  final Ref _ref;
  late final TextEditingController _pinCtrl;

  BillingSummaryNotifier(this._apiService, this._providerId, this._ref)
      : super(const BillingSummaryState()) {
    _pinCtrl = TextEditingController();
  }

  @override
  void dispose() {
    _pinCtrl.dispose();
    super.dispose();
  }

  TextEditingController get pinCtrl => _pinCtrl;

  void onProceed({
    required BillProvider provider,
    required String phoneNumber,
    required double amount,
    required String meterNumber,
    required String smartCardNumber,
    required PaymentOption? selectedOption,
  }) {
    _pinCtrl.clear();
    state = state.copyWith(
      provider: provider,
      phoneNumber: phoneNumber,
      amount: amount,
      meterNumber: meterNumber,
      smartCardNumber: smartCardNumber,
      selectedOption: selectedOption,
    );
    openBottomSheet(
        sheet: BillPinBottomSheet(providerId: provider.id), height: 270);
  }

  void onPinEntered(String? pin) {
    if (pin == null) {
      return showErrorText('PIN must be 4 digits');
    }
    if (pin.length != 4) {
      return;
    }
    _pinCtrl.text = pin;
    _makePurchase();
  }

  Future<void> _makePurchase() async {
    final provider = state.provider;
    final phoneNumber = state.phoneNumber;
    final amount = state.amount;
    final meterNumber = state.meterNumber;
    final smartCardNumber = state.smartCardNumber;
    final selectedOption = state.selectedOption;
    final pin = _pinCtrl.text;

    if (provider == null || phoneNumber == null || amount == null) {
      showErrorText("Invalid data provided");
      return;
    }

    final wallet = _ref.read(homeProvider).wallet;
    final walletNumber = wallet.data?.wallet.walletIdAccountNumber;
    if (walletNumber == null) {
      showErrorText("Wallet not found");
      return;
    }

    state = state.copyWith(isProcessing: true);
    showLoading("Processing purchase…");

    try {
      PurchaseAnyProviderRequest request;
      late PurchaseAnyProviderResponse response;

      switch (provider.type) {
        case BillType.airtime:
          request = PurchaseAnyProviderRequest(
            version: '5',
            command: 'execTransaction',
            purchaseAnyProviderRequestOperator: num.tryParse(provider.id),
            fromWalletIdAccountNumber: walletNumber,
            serviceType: provider.name,
            amount: amount.toMoneyFormat,
            msisdn: phoneNumber,
            transactionPin: pin,
            id: provider.id,
            simulate: int.tryParse(provider.id),
          );
          response = await _apiService.purchaseAirtimeProvider(request);
          break;

        case BillType.data:
          request = PurchaseAnyProviderRequest(
            version: '5',
            command: 'execTransaction',
            purchaseAnyProviderRequestOperator: num.tryParse(provider.id),
            fromWalletIdAccountNumber: walletNumber,
            serviceType: selectedOption!.name,
            amount: amount.toMoneyFormat,
            msisdn: phoneNumber,
            transactionPin: pin,
            dataType: selectedOption.id,
            productId: selectedOption.id,
            simulate: int.tryParse(selectedOption.id),
          );
          response = await _apiService.purchaseMobileData(request);
          break;

        case BillType.cableTV:
          request = PurchaseAnyProviderRequest(
            version: '5',
            command: 'execTransaction',
            purchaseAnyProviderRequestOperator: num.tryParse(provider.id),
            fromWalletIdAccountNumber: walletNumber,
            serviceType: selectedOption!.name,
            bouquetTypes: selectedOption.name,
            amount: amount.toMoneyFormat,
            msisdn: phoneNumber,
            transactionPin: pin,
            accountId: smartCardNumber,
            productId: selectedOption.id,
            simulate: int.tryParse(selectedOption.id),
          );
          response = await _apiService.purchaseCableTvProvider(request);
          break;

        case BillType.electricity:
          request = PurchaseAnyProviderRequest(
              version: '5',
              command: 'execTransaction',
              fromWalletIdAccountNumber: walletNumber,
              purchaseAnyProviderRequestOperator: num.tryParse(provider.id),
              serviceType: selectedOption!.name,
              billType: selectedOption.name, // Can be adjusted
              msisdn: phoneNumber,
              transactionPin: pin,
              amountOperator: amount.toMoneyFormat,
              accountId: meterNumber,
              productId: selectedOption.id,
              simulate: int.tryParse(selectedOption.id));
          response = await _apiService.purchaseElectricityProvider(request);
          break;
      }

      // Validate response content
      if (response.error == null) {
        throw Exception("Empty response from server.");
      }
      if (response.error == true) {
        throw Exception(
            response.message ?? "Purchase failed, please contact support.");
      }
      _ref.read(dashboardProvider).init();

      unawaited(
        navigator.pushNamedAndRemoveUntil(
          BillTransactionSuccessScreen.routeName,
          (route) => false, // Remove all previous routes
        ),
      );
    } catch (e) {
      showErrorText('Purchase failed: ${e.toString()}');
    } finally {
      state = state.copyWith(isProcessing: false);
      navigator.pop(); // Close loading
    }
  }
}
