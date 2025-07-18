import "dart:async";
import "dart:developer";
import "dart:math" hide log;

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/investment/create_investment_request.dart";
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
  static const tenors = ["3 months", "6 months", "12 months"]; // in months

  String? selectedTenor;
  final pinCtrl = TextEditingController();

  /// Call when user picks a tenor from your dropdown
  void onTenorChanged(String? tenor) {
    if (tenor == null) return;
    selectedTenor = tenor;
    notify();
  }

  /// Call when user taps “Confirm” in summary to show PIN sheet
  void onProceed() {
    pinCtrl.clear();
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

      if (selected.plan == null ||
          selected.amount == null ||
          selectedTenor == null) {
        throw Exception("Plan, amount or tenor not set");
      }

      final walletBalance =
          _ref.read(homeProvider).wallet.data?.wallet.availableBalance;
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

      final walletId =
          _ref.read(homeProvider).wallet.data?.wallet.walletIdAccountNumber;

      if (walletId == null) {
        showError("Wallet ID not found");
        return;
      }

      final req = CreateLendaInvestmentRequest(
        investmentType: selected.plan!.title,
        investmentTenor: selectedTenor!,
        investmentAmount: selected.amount!.replaceAll(",", ""),
        transactionPin: pinCtrl.text,
        fromWalletIdAccountNumber: walletId,
      );

      await _service.createInvestment(req);

      // Handle API response with error == true
      // if (res == true) {
      //   showError(res.message ?? "Something went wrong, try again");
      //   return;
      // }

      showText("Investment created successfully!");
      await notify();

      unawaited(navigator.pushNamed(TransactionSuccessfulScreen.routeName));
    } catch (e, st) {
      log("Investment error: $e", stackTrace: st);
      showError(e.toString().replaceFirst("Exception: ", ""));
    }
  }

  Future<void> notify() async {
    var userDetails = _ref.read(homeProvider);
    var senderAcctNo = userDetails.wallet.data!.wallet.walletIdAccountNumber;

    var senderAcctRes = await _service.getSenderAccount(senderAcctNo);
    var senderDetails = senderAcctRes.data;
    if (senderDetails == null) {
      throw TradeLendaException(
        "Unable to get your details. Try loggin in again",
      );
    }
  }
}
