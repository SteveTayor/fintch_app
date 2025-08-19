import "dart:async";
import "dart:convert";
import "dart:developer";

import "package:firebase_auth/firebase_auth.dart";
import "package:flutter/material.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/base/base_model_response.dart";
import "../../../../services/api/models/bills/airtime_topup/purchase_airtime_request.dart";
import "../../../../services/api/models/bills/airtime_topup/purchase_airtime_response.dart";
import "../../../../services/api/models/bills/cabletv/cabletv_provider_response.dart";
import "../../../../services/api/models/bills/electricity/electricity_response.dart";
import "../../../../services/firebase/local_notification/local_notifications_tray.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../authentication/biometrci/provider/biometric_service.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../invest/lend_with_tradelenda/lend_with_tradelenda/component/investment_summary_pin.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../../home/providers/home_provider.dart";
import "../../transfer_summary/views/bottom_sheets/pin_bottom_sheet.dart";
import "../state/bill_model.dart";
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
  bool _isProcessing = false;

  BillingSummaryNotifier(this._apiService, this._providerId, this._ref)
      : super(const BillingSummaryState()) {
    _pinCtrl = TextEditingController();
  }

  /// Call this whenever a user successfully performs an action
  // Future<void> showUserActionNotification({
  //   required String title,
  //   required String body,
  // }) async {
  //   await flutterLocalNotificationsPlugin.show(
  //     DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique id
  //     title,
  //     body,
  //     NotificationDetails(
  //       android: AndroidNotificationDetails(
  //         channel.id,
  //         channel.name,
  //         channelDescription: channel.description,
  //         importance: Importance.max,
  //         priority: Priority.high,
  //         icon: '@mipmap/ic_launcher',
  //       ),
  //       iOS: DarwinNotificationDetails(),
  //     ),
  //     payload: jsonEncode({
  //       "type": "user_action",
  //       "title": title,
  //       "body": body,
  //       "timestamp": DateTime.now().toIso8601String(),
  //     }),
  //   );
  // }

  @override
  void dispose() {
    _pinCtrl.dispose();
    _ref.read(biometricServiceProvider).stopAuthentication();
    log("BillingSummaryNotifier disposed, authentication stopped");
    super.dispose();
  }

  TextEditingController get pinCtrl => _pinCtrl;

  Future<void> onProceed({
    required BillProvider provider,
    required String phoneNumber,
    required double amount,
    required String meterNumber,
    required String smartCardNumber,
    required PaymentOption? selectedOption,
  }) async {
    if (_isProcessing) {
      log("onProceed already in progress, skipping");
      return;
    }

    _isProcessing = true;
    state = state.copyWith(isProcessing: true);
    log("onProceed called with provider: ${provider.name}, amount: $amount");
    try {
      _pinCtrl.clear();
      state = state.copyWith(
        provider: provider,
        phoneNumber: phoneNumber,
        amount: amount,
        meterNumber: meterNumber,
        smartCardNumber: smartCardNumber,
        selectedOption: selectedOption,
      );

      // final currentUser = FirebaseAuth.instance.currentUser;
      // if (currentUser == null) {
      //   log("Session expired: No current user");
      //   showErrorText("Session expired. Please log in again.");
      //   await SecureStorageHelper.instance.clearTransactionPin();
      //   await SecureStorageHelper.instance.clearBiometricData();
      //   navigator.pushNamedAndRemoveUntil('/login', (_) => false);
      //   return;
      // }

      final biometricService = _ref.read(biometricServiceProvider);
      log("Biometric transaction enabled: ${biometricService.isBiometricTransactionEnabled}");
      if (biometricService.isBiometricTransactionEnabled) {
        final isAvailable = await biometricService.isAvailable();
        log("Biometric available: $isAvailable");
        if (isAvailable) {
          showLoading("Authenticating...");
          final authenticated = await biometricService.authenticate(
            type: BiometricAuthType.transaction,
            cancelButtonText: "Use PIN",
            biometricHint: "",
            biometricRequiredTitle: "Authorize Transaction",
            signInTitle:
                "Authorize Transaction", // Match InvestmentSummaryProvider
          );
          cancelLoading();

          if (authenticated) {
            log("Biometric authentication succeeded");
            final storedPin =
                await SecureStorageHelper.instance.getTransactionPin();
            if (storedPin == null) {
              log("Invalid transaction PIN: $storedPin");
              showErrorText(
                  "No valid transaction PIN found. Please enter PIN manually.");
              unawaited(
                openBottomSheet(
                  sheet: BillPinBottomSheet(providerId: provider.id),
                  height: 270,
                ),
              );
              return;
            }
            log("Using stored PIN: $storedPin");
            _pinCtrl.text = storedPin;
            await _makePurchase();
            return;
          }
          log("Biometric authentication failed or was cancelled");
          // showErrorText("Biometric authentication failed. Please use PIN.");
        } else {
          log("Biometrics not available");
          // showErrorText(
          //     "Biometric authentication not available. Please use PIN.");
        }
      } else {
        log("Biometric transaction not enabled");
        // showErrorText("Biometric authentication not enabled. Please use PIN.");
      }

      unawaited(
        openBottomSheet(
          sheet: BillPinBottomSheet(providerId: provider.id),
          height: 270,
        ),
      );
    } catch (e, st) {
      log("onProceed error: $e\nStackTrace: $st");
      if (e.toString().contains("auth_in_progress")) {
        showErrorText(
            "Authentication in progress. Please complete or cancel the current prompt.");
      } else {
        showErrorText("Failed to proceed with payment: $e");
      }
    } finally {
      _isProcessing = false;
      state = state.copyWith(isProcessing: false);
      cancelLoading();
      log("onProceed completed, reset _isProcessing");
    }
  }

  void onPinEntered(String? pin) {
    if (pin == null) {
      return showErrorText("PIN must be 4 digits");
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
    final walletNumber = wallet?.data?.wallet.walletIdAccountNumber;
    if (walletNumber == null) {
      showErrorText("Wallet not found");
      return;
    }

    state = state.copyWith(isProcessing: true);
    showLoading("Processing purchase…");

    try {
      PurchaseAnyProviderRequest request;
      ApiResponse response;

      switch (provider.type) {
        case BillType.airtime:
          request = PurchaseAnyProviderRequest(
            version: "5",
            command: "execTransaction",
            purchaseAnyProviderRequestOperator: num.tryParse(provider.id),
            fromWalletIdAccountNumber: walletNumber,
            serviceType: provider.name,
            amount: amount.toStringAsFixed(2),
            msisdn: phoneNumber,
            transactionPin: pin,
            id: provider.id,
            // simulate: int.tryParse(provider.id),
          );
          response = await _apiService.purchaseAirtimeProvider(request);
          break;

        case BillType.data:
          request = PurchaseAnyProviderRequest(
            version: "5",
            command: "execTransaction",
            purchaseAnyProviderRequestOperator: num.tryParse(provider.id),
            fromWalletIdAccountNumber: walletNumber,
            serviceType: selectedOption!.name,
            amount: amount.toStringAsFixed(2),
            msisdn: phoneNumber,
            transactionPin: pin,
            id: "",
            dataType: selectedOption.id,
            productId: selectedOption.id.toString(),
            // simulate: int.tryParse(provider.id),
          );
          response = await _apiService.purchaseMobileDataProvider(request);
          break;

        case BillType.cableTV:
          request = PurchaseAnyProviderRequest(
            version: "5",
            command: "execTransaction",
            purchaseAnyProviderRequestOperator: num.tryParse(provider.id),
            fromWalletIdAccountNumber: walletNumber,
            serviceType: selectedOption!.name,
            bouquetTypes: selectedOption.name,
            amount: amount.toStringAsFixed(2),
            msisdn: phoneNumber,
            transactionPin: pin,
            accountId: smartCardNumber,
            productId: selectedOption.id.toString(),
            // simulate: int.tryParse(provider.id),
          );
          response = await _apiService.purchaseCableTvProvider(request);
          break;

        case BillType.electricity:
          request = PurchaseAnyProviderRequest(
            version: "5",
            command: "execTransaction",
            fromWalletIdAccountNumber: walletNumber,
            operator: (provider.id),
            serviceType: (provider.id),
            billType: selectedOption?.name, // Can be adjusted
            msisdn: phoneNumber,
            transactionPin: pin,
            amountOperator: amount.toStringAsFixed(0),
            accountId: meterNumber,
            // amount: amount.toStringAsFixed(2),
            productId: int.tryParse(selectedOption!.id),
            // simulate: int.tryParse(provider.id),
          );
          response = await _apiService.purchaseElectricityProvider(request);
          break;
      }

      // Validate response content
      // if (response.error == f) {
      //   throw Exception("Empty response from server.");
      // }
      if (response.error == true) {
        throw Exception(
          response.message ?? "Purchase failed, please contact support.",
        );
      }

      // ✅ Explicitly handle success
      if (response.error == false) {
        final resultData = response.data?["result"];
        final instructions = resultData?["instructions"] as String?;
        String? token;
        String? unit;
        String? meterNumber;
        String? beneficiaryName;

        if (instructions != null && provider.type == BillType.electricity) {
          final tokenMatch = RegExp(r"^Token:\s+([\d\s]+)", multiLine: true)
              .firstMatch(instructions);
          final unitMatch =
              RegExp(r"Unit:\s+(\d+\.\d+)").firstMatch(instructions);

          token = tokenMatch?.group(1)?.replaceAll(" ", "");
          unit = unitMatch?.group(1);
          meterNumber = resultData?["accountId"];
          beneficiaryName = resultData?["operator"]?["name"];
        }

        _ref.read(dashboardProvider).init();
        _ref.read(globalProvider.notifier).repeatedlyCallBalance();
        await flutterLocalNotificationsPlugin.show(
          DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique id
          "Payment Successful",
          "You successfully purchased ${provider.name} for ₦${amount.toStringAsFixed(2)}",
          NotificationDetails(
            android: AndroidNotificationDetails(
              channel.id,
              channel.name,
              channelDescription: channel.description,
              importance: Importance.max,
              priority: Priority.high,
              icon: "@mipmap/ic_launcher",
            ),
            iOS: DarwinNotificationDetails(),
          ),
          payload: jsonEncode({
            "type": "transaction",
            "provider": provider.name,
            "amount": amount,
            "phoneNumber": phoneNumber,
          }),
        );

        unawaited(
          navigator.pushNamedAndRemoveUntil(
            BillTransactionSuccessScreen.routeName,
            (route) => false,
            arguments: {
              if (token != null) "token": token,
            },
          ),
        );

        // unawaited(
        //   navigator.pushNamedAndRemoveUntil(
        //     BillTransactionSuccessScreen.routeName,
        //     (route) => false,
        //     arguments: {
        //       'token': token,
        //       'isElectricity': provider.type == BillType.electricity,
        //     },
        //   ),
        // );
        // _ref.read(dashboardProvider).init();
        // _ref.read(globalProvider.notifier).repeatedlyCallBalance();

        // unawaited(
        //   navigator.pushNamedAndRemoveUntil(
        //     BillTransactionSuccessScreen.routeName,
        //     (route) => false,
        //   ),
        // );
        return;
      }
    } catch (e) {
      cancelLoading();
      showErrorText("Purchase failed: $e");
    } finally {
      state = state.copyWith(isProcessing: false);
    }
  }
}
