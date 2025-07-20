import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../home/home/providers/home_provider.dart";

final redeemInvestmentProvider = ChangeNotifierProvider.autoDispose(
  (ref) => RedeemInvestmentProvider(ref, ref.read(apiServiceProvider)),
);

class RedeemInvestmentProvider extends ChangeNotifier {
  final Ref _ref;
  final ApiService _service;

  RedeemInvestmentProvider(this._ref, this._service) {
    _initAmountWithInvestmentBalance(); // Auto-set on creation
  }

  final amountCtrl = TextEditingController();
  final otpCtrl = TextEditingController();
  bool _isEnabled = false;

  bool isLoading = false;
  bool get enabled => _isEnabled;

  void _initAmountWithInvestmentBalance() {
    final investmentBalance = _ref.read(homeProvider).investmentBalance;
    if (investmentBalance != null) {
      amountCtrl.text =
          investmentBalance.toStringAsFixed(2); // Raw value, not formatted
    }
  }

  /// Validates if amount entered is more than wallet balance
  bool validateAmountAgainstWalletBalance() {
    final state = _ref.read(globalProvider);
    final currentWalletBalance =
        double.tryParse(state.walletBalance.value?.accountBalance ?? "0") ?? 0;
    final enteredAmount =
        double.tryParse(amountCtrl.text.replaceAll(",", "")) ?? 0;

    return enteredAmount <= currentWalletBalance;
  }

  /// Call to send OTP
  Future<void> getOtp() async {
    try {
      isLoading = true;
      notifyListeners();

      // await _service.sendOtpForInvestment();
      showText("OTP sent ");
    } catch (e) {
      throw TradeLendaException(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> redeem(BuildContext context) async {
    final pin = null;
    // await showTransactionPinBottomSheet(context);
    if (pin == null || pin.length != 4) return;

    if (!validateAmountAgainstWalletBalance()) {
      showErrorText("Amount exceeds your wallet balance");
      return;
    }

    try {
      isLoading = true;
      notifyListeners();

      final amount = amountCtrl.text.replaceAll(",", "");
      final otp = otpCtrl.text.trim();

      // final response = await _service.redeemLendaInvestment(
      //   amount: amount,
      //   otp: otp,
      //   pin: pin,
      // );

      _ref.read(dashboardProvider).init();
      showText("Investment redeemed successfully");
      Navigator.pop(context);
    } catch (e) {
      throw TradeLendaException(e.toString());
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    amountCtrl.dispose();
    otpCtrl.dispose();
    super.dispose();
  }
}
