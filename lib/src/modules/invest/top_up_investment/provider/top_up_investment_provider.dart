import 'dart:async';
import "dart:convert";
import "dart:developer";
import 'package:flutter/material.dart';
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import 'package:flutter_riverpod/flutter_riverpod.dart';
import "../../../../configs/route_config.dart";
import '../../../../reuseable/components/loading/show_loading.dart';
import '../../../../reuseable/providers/global_provider.dart';
import '../../../../reuseable/utils/exceptions/trade_lenda_exception.dart';
import '../../../../reuseable/utils/open_bottom_sheet.dart';
import '../../../../reuseable/utils/show_error.dart';
import '../../../../reuseable/utils/show_text.dart';
import '../../../../services/api/api_service.dart';
import "../../../../services/api/models/investment/topup_investment_request.dart";
import "../../../../services/firebase/local_notification/local_notifications_tray.dart";
import '../../../../services/storage/secure_storage_helper.dart';
import '../../../authentication/biometrci/provider/biometric_service.dart';
import '../../../dashboard/providers/dashboard_provider.dart';
import '../../../dashboard/views/dashboard_screen.dart';
import "../../../home/home/providers/home_provider.dart";
import "../model/top_up_investment_state.dart";
import '../views/components/topUp_investment_bottomsheet.dart';

final topUpInvestmentProvider = StateNotifierProvider.autoDispose<
    TopUpInvestmentProvider, TopUpInvestmentState>(
  (ref) => TopUpInvestmentProvider(ref, ref.read(apiServiceProvider)),
);

class TopUpInvestmentProvider extends StateNotifier<TopUpInvestmentState> {
  final Ref _ref;
  final ApiService _service;

  TopUpInvestmentProvider(this._ref, this._service)
      : super(TopUpInvestmentState(
          amountCtrl: TextEditingController(),
          pinCtrl: TextEditingController(),
        ));

  String get walletBalanceFormatted {
    final balanceStr =
        _ref.read(globalProvider).walletBalance.value?.accountBalance ?? "0";
    final balance = double.tryParse(balanceStr) ?? 0.0;
    return "₦${balance.toStringAsFixed(0)}";
  }

  double get walletBalance {
    final balanceStr =
        _ref.read(homeProvider).wallet?.data?.wallet.availableBalance ?? "0";
    return double.tryParse(balanceStr) ?? 0.0;
  }

  bool get isEnabled =>
      state.selectedAccount != null &&
      state.amountCtrl.text.isNotEmpty &&
      state.investmentId != null;

  void toggleAccountExpansion() {
    state = state.copyWith(isAccountExpanded: !state.isAccountExpanded);
  }

  void setSelectedAccount(String? account) {
    state = state.copyWith(isAccountExpanded: false, selectedAccount: account);
  }

  void setInvestmentId(String? id) {
    state = state.copyWith(investmentId: id);
  }

  bool validateAmount() {
    final enteredAmount =
        double.tryParse(state.amountCtrl.text.replaceAll(",", "")) ?? 0;
    return enteredAmount > 0 && enteredAmount <= walletBalance;
  }

  void onPinEntered(String? pin) {
    if (pin == null) {
      showErrorText("PIN must be 4 digits");
      state = state.copyWith(errorMessage: "PIN must be 4 digits");
      return;
    }
    if (pin.length != 4) return;
    state = state.copyWith(pinCtrl: TextEditingController(text: pin));
    submitTopUp();
  }

  Future<void> onProceed() async {
    state =
        state.copyWith(pinCtrl: TextEditingController(), errorMessage: null);

    if (state.investmentId == null) {
      showErrorText("Please select an investment");
      state = state.copyWith(errorMessage: "Please select an investment");
      return;
    }
    if (state.selectedAccount == null || state.selectedAccount!.isEmpty) {
      showErrorText("Please select an account");
      state = state.copyWith(errorMessage: "Please select an account");
      return;
    }
    final amount = double.tryParse(state.amountCtrl.text.replaceAll(",", ""));
    if (amount == null || amount <= 0) {
      showErrorText("Enter a valid amount");
      state = state.copyWith(errorMessage: "Enter a valid amount");
      return;
    }
    if (amount > walletBalance) {
      showErrorText("Amount exceeds your wallet balance");
      state =
          state.copyWith(errorMessage: "Amount exceeds your wallet balance");
      return;
    }

    final biometricService = _ref.read(biometricServiceProvider);
    if (biometricService.isBiometricTransactionEnabled) {
      final isAvailable = await biometricService.isAvailable();
      if (isAvailable) {
        showLoading("Authenticating...");
        final authenticated = await biometricService.authenticate(
          type: BiometricAuthType.transaction,
          cancelButtonText: "Use PIN",
          biometricHint: "Verify to authorize investment",
          biometricRequiredTitle: "Authorize Investment",
          signInTitle: "Authorize Investment",
        );
        cancelLoading();

        if (authenticated) {
          final storedPin =
              await SecureStorageHelper.instance.getTransactionPin();
          if (storedPin == null) {
            showErrorText(
                "No valid transaction PIN found. Please enter PIN manually.");
            state =
                state.copyWith(errorMessage: "No valid transaction PIN found");
            unawaited(
              openBottomSheet(
                sheet: const TopUpInvestmentPinBottomSheet(),
                height: 270,
              ),
            );
            return;
          }
          state =
              state.copyWith(pinCtrl: TextEditingController(text: storedPin));
          await submitTopUp();
          return;
        }
      }
    }

    unawaited(
      openBottomSheet(
        sheet: const TopUpInvestmentPinBottomSheet(),
        height: 270,
      ),
    );
  }

  Future<void> submitTopUp() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      showLoading("Processing investment top-up...");
      final amount =
          state.amountCtrl.text.replaceAll(",", ""); // Use string as per DTO
      final walletId =
          _ref.read(homeProvider).wallet?.data?.wallet.walletIdAccountNumber;

      final topUpResponse = await _service.topUpLendaInvestment(
        TopupLendaInvestmentRequest(
          id: state.investmentId!,
          topUpAmount: amount, // String
          transactionPin: state.pinCtrl.text.trim(),
          fromWalletIdAccountNumber: walletId, // Optional
        ),
      );
      cancelLoading();

      if (topUpResponse.error) {
        final errorMessage =
            topUpResponse.message ?? "Failed to top up investment";
        log("Top-up failed: $errorMessage");
        state = state.copyWith(errorMessage: errorMessage);
        showError(errorMessage); // Use showError for error messages
        return;
      }

      // Success case
      log("Top-up successful: ${topUpResponse.message}");
      _ref.read(dashboardProvider).init();
      showText(topUpResponse.message ?? "Investment top-up successful");
      // local notification tray here
      final payload = jsonEncode({
        "type": "investment",
        "id": state.investmentId,
        "amount": amount,
      });

      await flutterLocalNotificationsPlugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique id
        "Investment Top-up Successful",
        "You have successfully topped up ₦$amount to your investment.",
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
        payload: payload,
      );
      unawaited(
        navigator.pushNamedAndRemoveUntil(
          DashboardScreen.routeName,
          (_) => false,
        ),
      );
    } catch (e) {
      cancelLoading();
      showErrorText(e.toString());
      state = state.copyWith(errorMessage: e.toString());
      throw TradeLendaException(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  @override
  void dispose() {
    state.amountCtrl.dispose();
    state.pinCtrl.dispose();
    super.dispose();
  }
}
