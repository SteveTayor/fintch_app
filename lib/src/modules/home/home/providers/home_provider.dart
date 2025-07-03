import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/api/models/loan/get_loan_statistics_response.dart";
import "../../../../services/api/models/profile/get_profile_response.dart";
import "../../../../services/api/models/transfer/get_transfer_transaction_history_response.dart";
import "../../../../services/api/models/wallet/get_wallet_response.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../invest/save_with_arm/views/save_with_arm_screen.dart";
import "../../../profiles/complete_your_profile/views/complete_your_profile_screen.dart";
import "../../pay_bills/views/pay_bills_screen.dart";
import "../../transfer_funds/providers/transfer_funds_provider.dart";
import "../../transfer_funds/views/transfer_funds_screen.dart";
import "../../wallet_transaction_history/provider/wallet_transaction_provider.dart";
import "../../wallet_transaction_history/views/wallet_transaction_history_screen.dart";
import "../views/dialogs/fund_wallet_dialog.dart";
import "../views/dialogs/generate_wallet_dialog.dart";
import "../views/dialogs/make_transfer_dialog.dart";

final dashboardRecentTransactionProvider =
    Provider<TransferTransaction?>((ref) {
  final history = ref.watch(transactionHistoryProvider);
  return history.latestTransaction;
});

final homeProvider = ChangeNotifierProvider((ref) => HomeProvider(ref));

class HomeProvider extends ChangeNotifier {
  final Ref _ref;
  HomeProvider(this._ref) {
    pageController.addListener(_listenToPageEvents);
  }
  int currentIndex = 0;
  bool showBalance = false;

  late GetProfileResponse userProfile;
  late GetBusinessProfileResponse businessProfile;
  late GetWalletResponse wallet;
  late GetLoanStatisticsResponse loanStatistics;
  late final pageController = PageController();

  void _listenToPageEvents() {
    currentIndex = pageController.page?.round() ?? 0;
    notifyListeners();
  }

  void onFundWallet() {
    showLendaDialog(
      dialog: FundWalletDialog(wallet.data!.wallet.walletIdAccountNumber),
    );
  }

  void onMakeTransfer() {
    showLendaDialog(dialog: const MakeTransferDialog());
  }

  void onTransferToBank({required bool isIntra}) async {
    var provider = _ref.refresh(transferFundsProvider);
    provider.transferIsIntra = isIntra;
    _ref.read(globalProvider.notifier).repeatedlyCallBalance();
    navigator.pushNamed(TransferFundsScreen.routeName);
  }

  void onSeeAll() {
    navigator.pushNamed(WalletTransactionHistoryScreen.routeName);
  }

  void onBillPayment() {
    // showText("Coming in next release");
    navigator.pushNamed(PayBillsScreen.routeName);
  }

  Future<void> onCompleteProfile() async {
    await navigator.pushNamed(CompleteYourProfileScreen.routeName);
  }

  void onSaveWithArm() {
    navigator.pushNamed(SaveWithArmScreen.routeName);
  }

  void onEarnWithUs() {
    _ref.read(dashboardProvider).onDestinationSelected(2);
  }

  void onProfileAvatar() {
    _ref.read(dashboardProvider).onDestinationSelected(3);
  }

  void onViewLoan() {
    _ref.read(dashboardProvider).onDestinationSelected(1);
  }

  void onEstatement() {
    showLendaDialog(dialog: const GenerateWalletDialog());
  }

  void toggleBalanceVisibility() {
    showBalance = !showBalance;
    notifyListeners();
  }

  void onGetLoan() {
    _ref.read(dashboardProvider).onDestinationSelected(1);
  }

  void onBuyAirtime() {
    showText("Coming in next release");
  }

  void onBuyData() {
    showText("Coming in next release");
  }

  Future<void> fetchRecentTransaction() async {
    await _ref.read(transactionHistoryProvider).loadTransactions();
  }
}
