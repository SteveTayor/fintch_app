import "dart:async";
import "dart:convert";
import "dart:developer";
import "dart:math" hide log;

import "package:flutter/material.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/investment/create_investment_request.dart";
import "../../../../services/firebase/local_notification/local_notifications_tray.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../authentication/biometrci/provider/biometric_service.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../home/home/providers/home_provider.dart";
import "../../../home/transfer_summary/views/bottom_sheets/pin_bottom_sheet.dart";
import "../../transaction_successful/views/transaction_successful_screen.dart";
import "../lend_with_tradelenda/component/investment_summary_pin.dart";
import "seected_investment_provider.dart";

final investmentSummaryProvider = Provider(
  (ref) => InvestmentSummaryProvider(
    ref,
    ref.read(apiServiceProvider),
  ),
);

class InvestmentSummaryProvider {
  final Ref _ref;
  final ApiService _service;
  InvestmentSummaryProvider(this._ref, this._service);

  // allowed tenors
  static const tenors = [
    "3 Months",
    "6 Months",
    "12 Months",
    "24 Months"
  ]; // in months

  String? selectedTenor;
  final pinCtrl = TextEditingController();

  /// Call when user picks a tenor from your dropdown
  void onTenorChanged(String? tenor) {
    if (tenor == null) return;
    selectedTenor = tenor;
    notify();
  }

  /// Call when user taps “Confirm” in summary to show PIN sheet or biometric
  Future<void> onProceed() async {
    pinCtrl.clear();
    // Check if biometric is enabled and available
    final biometricService = _ref.read(biometricServiceProvider);
    if (biometricService.isBiometricTransactionEnabled) {
      final isAvailable = await biometricService.isAvailable();
      if (isAvailable) {
        showLoading("Authenticating...");
        final authenticated = await biometricService.authenticate(
          type: BiometricAuthType.transaction,
          cancelButtonText: "Use PIN", // Dynamic button text for transactions
          biometricHint: "Verify to authorize investment",
          biometricRequiredTitle: "Authorize Investment",
          signInTitle: "Authorize Investment",
        );
        cancelLoading();

        if (authenticated) {
          // Proceed with investment if biometric authentication is successful
          // Retrieve stored transaction PIN
          final storedPin =
              await SecureStorageHelper.instance.getTransactionPin();
          if (storedPin == null) {
            showErrorText(
              "No valid transaction PIN found. Please enter PIN manually.",
            );
            openBottomSheet(
              sheet: const InvestmentPinBottomSheet(),
              height: 270,
            );
            return;
          }

          // Set the stored PIN in pinCtrl
          pinCtrl.text = storedPin;

          // Proceed with investment
          await _makeInvestment();
          return;
        }
        // If biometric fails or is cancelled, fall back to PIN
        // showText("Biometric authentication failed. Please use PIN.");
      }
    }
    openBottomSheet(
      sheet: const InvestmentPinBottomSheet(), // your 4-digit PIN UI
      height: 270,
    );
  }

  /// Called by your PIN sheet when PIN length is 4
  void onPinEntered(String? pin) {
    if (pin == null) {
      return showError("PIN must be 4 digits");
    }
    if (pin.length != 4) return;
    pinCtrl.text = pin;
    _makeInvestment();
  }

  /// Build & send the API request
  Future<void> _makeInvestment() async {
    try {
      navigator.pop(); // close PIN sheet
      showLoading("Submitting your investment…");

      final selected = _ref.read(selectedInvestmentProvider);

      if (selected.plan == null) {
        throw Exception("Investment plan not selected.");
      }
      if (selected.amount == null) {
        throw Exception("Enter a valid investment amount.");
      }
      if (selectedTenor == null) {
        throw Exception("Investment tenor not selected.");
      }

      final walletBalance =
          _ref.read(homeProvider).wallet?.data?.wallet.availableBalance;
      final selectedAmount =
          double.tryParse(selected.amount!.replaceAll(",", ""));
      final availableBalance =
          double.tryParse(walletBalance?.replaceAll(",", "") ?? "");

      if (selectedAmount == null || availableBalance == null) {
        showError("Invalid amount or wallet balance format");
        return;
      }

      if (selectedAmount > availableBalance) {
        showError("Insufficient wallet balance");
        return;
      }

      if (selectedTenor == null || selectedTenor!.isEmpty) {
        showError("Please select an investment tenor");
        return;
      }

      final walletId =
          _ref.read(homeProvider).wallet?.data?.wallet.walletIdAccountNumber;

      if (walletId == null) {
        showError("Wallet ID not found");
        return;
      }

      final req = CreateLendaInvestmentRequest(
        investmentType: selected.plan!.title,
        investmentTenor: selectedTenor!,
        investmentAmount: selected.amount!.replaceAll(",", ""),
        transactionPin: pinCtrl.text.trim(),
        fromWalletIdAccountNumber: walletId.toString(),
      );
      // Log request data
      log("Creating investment with request: ${req.toJson()}");

      final response = await _service.createInvestment(req);

      // Log response details
      log("Investment response: error=${response.error}, message=${response.message}, "
          "investmentId=${response.data?.investmentDetail?.trackingId}, "
          "amount=${response.data?.investmentDetail?.investmentAmount}, "
          "status=${response.data?.investmentDetail?.investmentStatus}");

      // Handle API response with error == true
      // if (res == true) {
      //   showError(res.message ?? "Something went wrong, try again");
      //   return;
      // }
      if (response.error == true) {
        final errorMessage =
            response.message ?? "Something went wrong, try again";
        log("Investment failed: $errorMessage");
        showError(errorMessage);
        return;
      }

      _ref.read(dashboardProvider).init();
      _ref.read(globalProvider.notifier).repeatedlyCallBalance();
      unawaited(_ref.read(globalProvider.notifier).getInvestmentBalance());

      // ✅ Show local tray notification
      await flutterLocalNotificationsPlugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique id
        "Investment Successful",
        "You invested ₦${selected.amount} in ${selected.plan!.title} for $selectedTenor",
        NotificationDetails(
          android: AndroidNotificationDetails(
            channel.id,
            channel.name,
            channelDescription: channel.description,
            importance: Importance.max,
            priority: Priority.high,
            icon: "@mipmap/ic_launcher",
          ),
          iOS: const DarwinNotificationDetails(),
        ),

        payload: jsonEncode({
          "type": "investment",
          "id": response.data?.investmentDetail?.trackingId,
        }),
      );
      showText("Investment created successfully!");
      await notify();

      log("Navigating to TransactionSuccessfulScreen");
      unawaited(navigator.pushNamed(TransactionSuccessfulScreen.routeName));
    } catch (e, st) {
      log("Investment error: $e", stackTrace: st);
      showError(e.toString().replaceFirst("Exception: ", ""));
    }
  }

  Future<void> notify() async {
    var userDetails = _ref.read(homeProvider);
    var senderAcctNo = userDetails.wallet?.data!.wallet.walletIdAccountNumber;

    var senderAcctRes = await _service.getSenderAccount(senderAcctNo!);
    var senderDetails = senderAcctRes.data;
    if (senderDetails == null) {
      throw TradeLendaException(
        "Unable to get your details. Try loggin in again",
      );
    }
  }
}
