import "package:flutter/material.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/increase_user_limit/increase_user_transaction_limit_request.dart";
import "../../../profiles/business_details/views/business_details_screen.dart";
import "../views/dialogs/limit_increase_dialog.dart";

/// Provider to manage wallet settings screen and limit increase dialog
final walletSettingsProvider = ChangeNotifierProvider<WalletSettingsProvider>(
  (ref) => WalletSettingsProvider(ref, ref.read(apiServiceProvider)),
);

class WalletSettingsProvider extends ChangeNotifier {
  final Ref _ref;
  final ApiService _service;

  WalletSettingsProvider(this._ref, this._service);

  /// Options for limit dropdowns
  List<int> get transactionLimitOptions =>
      [10000, 50000, 100000, 200000, 500000, 1000000, 5000000, 10000000];
  List<int> get dailyLimitOptions =>
      [10000, 50000, 100000, 200000, 500000, 1000000, 5000000, 10000000];

  int? selectedTransactionLimit;
  int? selectedDailyLimit;

  /// Called when "Limit Increase" tile is tapped
  void onLimitIncreaseTap() {
    showLendaDialog(dialog: const LimitIncreaseDialog());
  }

  /// Called when "Upgrade For Business" tile is tapped
  void onUpgradeForBusiness() {
    navigator.pushNamed(BusinessDetailsScreen.routeName);
  }

  /// Called when headphone icon is pressed
  void onSupportTap() {}

  /// Close the limit increase dialog
  void closeLimitDialog() {
    navigator.pop();
  }

  /// Copy wallet account number to clipboard
  Future<void> copyAccountNumber(String accountNumber) async {
    await Clipboard.setData(ClipboardData(text: accountNumber));
    showText("Account number Copied!");
  }

  /// Handle selection from single-transaction dropdown
  void onTransactionLimitChanged(int? value) {
    selectedTransactionLimit = value;
    notifyListeners();
  }

  /// Handle selection from daily-transaction dropdown
  void onDailyLimitChanged(int? value) {
    selectedDailyLimit = value;
    notifyListeners();
  }

  /// Submit the limit increase request
  Future<void> sendLimitIncreaseRequest() async {
    if (selectedTransactionLimit == null || selectedDailyLimit == null) {
      showErrorText("Please select both limits");
      return;
    }

    try {
      // notifyListeners();
      closeLimitDialog();
      showLoading("Sending request...");

      final raw = await _service.increaseUserLimitforTransaction(
        IncreaseUserTransactionLimitRequest(
          transactionLimit: selectedTransactionLimit!,
          dailyTransactionLimit: selectedDailyLimit!,
        ),
      );
      if (raw.limitApprovalStatus.toLowerCase() == "rejected" ||
          raw.limitIncreaseStatus.toLowerCase() == "failed") {
        showErrorText("Limit increase was not approved.");
      }

      if (raw.limitApprovalStatus.toLowerCase() == "pending" ||
          raw.limitIncreaseStatus.toLowerCase() == "pending") {
        showText("Limit increase requested.");
      }
      // refresh wallet limits on home provider
      _ref.read(globalProvider.notifier).repeatedlyCallBalance();
      cancelLoading();
      showText(
        "Request sent successfully. You will be notified once approved.",
      );
    } catch (e) {
      cancelLoading();
      print(e.toString());
      final msg = e is TradeLendaException
          ? e.message
          : "Failed to send request, please try again.";
      showErrorText(msg);
    }
  }
}
