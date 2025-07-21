import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../configs/route_config.dart';
import '../../../../reuseable/components/loading/show_loading.dart';
import '../../../../reuseable/providers/global_provider.dart';
import '../../../../reuseable/utils/exceptions/trade_lenda_exception.dart';
import '../../../../reuseable/utils/open_bottom_sheet.dart';
import '../../../../reuseable/utils/show_error.dart';
import '../../../../reuseable/utils/show_text.dart';
import '../../../../services/api/api_service.dart';
import "../../../../services/api/models/investment/get_otp_for_investment_request.dart";
import '../../../../services/api/models/investment/redeem_investment_request.dart';
import '../../../../services/storage/secure_storage_helper.dart';
import '../../../authentication/biometrci/provider/biometric_service.dart';
import '../../../dashboard/providers/dashboard_provider.dart';
import '../../../dashboard/views/dashboard_screen.dart';
import '../../../home/home/providers/home_provider.dart';
import '../components/redeem_pin_bottomsheet.dart';
import '../model/redeem_investment_state.dart';

final redeemInvestmentProvider = StateNotifierProvider.autoDispose<
    RedeemInvestmentProvider, RedeemInvestmentState>(
  (ref) => RedeemInvestmentProvider(ref, ref.read(apiServiceProvider)),
);

class RedeemInvestmentProvider extends StateNotifier<RedeemInvestmentState> {
  final Ref _ref;
  final ApiService _service;

  RedeemInvestmentProvider(this._ref, this._service)
      : super(RedeemInvestmentState(
          amountCtrl: TextEditingController(),
          pinCtrl: TextEditingController(),
          otpCtrl: TextEditingController(),
        )) {
    _initAmountWithInvestmentBalance();
  }

  void _initAmountWithInvestmentBalance() {
    final investmentBalance = _ref.read(homeProvider).investmentBalance;
    if (investmentBalance != null) {
      state = state.copyWith(
        amountCtrl:
            TextEditingController(text: investmentBalance.toStringAsFixed(0)),
      );
    }
  }

  String get walletBalanceFormatted {
    final balanceStr =
        _ref.read(globalProvider).walletBalance.value?.accountBalance ?? "0";
    final balance = double.tryParse(balanceStr) ?? 0.0;
    return "₦${balance.toStringAsFixed(0)}";
  }

  double get investmentBalance {
    final balance = _ref.read(homeProvider).investmentBalance ?? 0.0;
    return balance;
  }

  bool get isEnabled {
    final amount =
        double.tryParse(state.amountCtrl.text.replaceAll(",", "")) ?? 0;
    return state.investmentId != null &&
        state.amountCtrl.text.isNotEmpty &&
        amount > 0 &&
        amount <= investmentBalance &&
        state.otpCtrl.text.length == 6;
  }

  bool get canRequestOtp {
    final amount =
        double.tryParse(state.amountCtrl.text.replaceAll(",", "")) ?? 0;
    return state.investmentId != null &&
        amount > 0 &&
        amount <= investmentBalance;
  }

  void setInvestmentId(String? id) {
    state = state.copyWith(investmentId: id);
  }

  bool validateAmount() {
    final enteredAmount =
        double.tryParse(state.amountCtrl.text.replaceAll(",", "")) ?? 0;
    return enteredAmount > 0 && enteredAmount <= investmentBalance;
  }

  void onOtpEntered(String? otp) {
    if (otp == null || otp.length != 6) {
      showErrorText("OTP must be 6 digits");
      state = state.copyWith(errorMessage: "OTP must be 6 digits");
      return;
    }
    state = state.copyWith(
        otpCtrl: TextEditingController(text: otp), errorMessage: null);
  }

  Future<void> requestOtp() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      showLoading("Requesting OTP...");
      final otpResponse = await _service.getLendaOTP(
        GetOtpLendaInvestmentRequest(
          investmentId: state.investmentId!,
          amount: int.parse(state.amountCtrl.text.replaceAll(",", "")),
        ),
      );
      cancelLoading();

      if (!otpResponse.success) {
        showErrorText(otpResponse.error ?? "Failed to request OTP");
        state = state.copyWith(
            errorMessage: otpResponse.error ?? "Failed to request OTP");
        return;
      }

      showText("OTP sent to your registered email");
    } catch (e) {
      cancelLoading();
      showErrorText(e.toString());
      state = state.copyWith(errorMessage: e.toString());
      throw TradeLendaException(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> onProceed() async {
    state =
        state.copyWith(pinCtrl: TextEditingController(), errorMessage: null);

    // Validate inputs
    if (state.investmentId == null) {
      showErrorText("Please select an investment");
      state = state.copyWith(errorMessage: "Please select an investment");
      return;
    }
    final amount = double.tryParse(state.amountCtrl.text.replaceAll(",", ""));
    if (amount == null || amount <= 0) {
      showErrorText("Enter a valid amount");
      state = state.copyWith(errorMessage: "Enter a valid amount");
      return;
    }
    if (amount > investmentBalance) {
      showErrorText("Amount exceeds your investment balance");
      state = state.copyWith(
          errorMessage: "Amount exceeds your investment balance");
      return;
    }
    if (state.otpCtrl.text.length != 6) {
      showErrorText("Please enter a valid 6-digit OTP");
      state = state.copyWith(errorMessage: "Please enter a valid 6-digit OTP");
      return;
    }

    // Biometric authentication
    final biometricService = _ref.read(biometricServiceProvider);
    if (biometricService.isBiometricTransactionEnabled) {
      final isAvailable = await biometricService.isAvailable();
      if (isAvailable) {
        showLoading("Authenticating...");
        final authenticated = await biometricService.authenticate(
          type: BiometricAuthType.transaction,
          cancelButtonText: "Use PIN",
          biometricHint: "Verify to authorize redemption",
          biometricRequiredTitle: "Authorize Redemption",
          signInTitle: "Authorize Redemption",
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
                sheet: const RedeemInvestmentPinBottomSheet(),
                height: 270,
              ),
            );
            return;
          }
          state =
              state.copyWith(pinCtrl: TextEditingController(text: storedPin));
          await redeem();
          return;
        }
      }
    }

    // Show PIN bottom sheet
    unawaited(
      openBottomSheet(
        sheet: const RedeemInvestmentPinBottomSheet(),
        height: 270,
      ),
    );
  }

  Future<void> redeem() async {
    try {
      state = state.copyWith(isLoading: true, errorMessage: null);
      showLoading("Processing redemption...");
      final amount = int.parse(state.amountCtrl.text.replaceAll(",", ""));
      final response = await _service.redeemLendaInvestment(
        RedeemLendaInvestmentRequest(
          investmentId: state.investmentId!,
          amount: amount,
          transactionPin: state.pinCtrl.text.trim(),
          otp: state.otpCtrl.text.trim(),
        ),
      );
      cancelLoading();

      if (!response.success) {
        showErrorText(response.error ?? "Failed to redeem investment");
        state = state.copyWith(
            errorMessage: response.error ?? "Failed to redeem investment");
        return;
      }

      _ref.read(dashboardProvider).init();
      showText("Investment redeemed successfully");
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

  void onPinEntered(String? pin) {
    if (pin == null || pin.length != 4) {
      showErrorText("PIN must be 4 digits");
      state = state.copyWith(errorMessage: "PIN must be 4 digits");
      return;
    }
    state = state.copyWith(pinCtrl: TextEditingController(text: pin));
    redeem();
  }

  @override
  void dispose() {
    state.amountCtrl.dispose();
    state.pinCtrl.dispose();
    state.otpCtrl.dispose();
    super.dispose();
  }
}
