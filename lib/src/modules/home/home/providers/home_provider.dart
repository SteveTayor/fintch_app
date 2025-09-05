import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/api/models/loan/get_loan_statistics_response.dart";
import "../../../../services/api/models/profile/get_profile_response.dart";
import "../../../../services/api/models/transfer/get_alltransactions_response.dart";
import "../../../../services/api/models/transfer/get_transfer_transaction_history_response.dart";
import "../../../../services/api/models/wallet/get_wallet_response.dart";
import "../../../authentication/biometrci/provider/biometric_service.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../invest/lend_with_tradelenda/lend_with_tradelenda/views/lend_with_tradelenda_screen.dart";
import "../../../invest/save_with_arm/views/save_with_arm_screen.dart";
import "../../../notification/views/notification_screen.dart";
import "../../../profiles/complete_your_profile/views/complete_your_profile_screen.dart";
import "../../../profiles/identity_verification/views/identity_verification_screen.dart";
import "../../pay_bills/state/bill_model.dart";
import "../../pay_bills/views/pay_bills_screen.dart";
import "../../transfer_funds/providers/transfer_funds_provider.dart";
import "../../transfer_funds/views/transfer_funds_screen.dart";
import "../../transfer_funds/views/transferfunds_flow/funds_transfer_flow.dart";
import "../../transfer_funds/views/transferfunds_flow/provider/funds_trransfer_flow.dart";
import "../../wallet_transaction_history/provider/wallet_transaction_provider.dart";
import "../../wallet_transaction_history/views/components/updated/updated_provider.dart";
import "../../wallet_transaction_history/views/components/updated/wallet_transaction_history_screen.dart";
import "../../wallet_transaction_history/views/wallet_transaction_history_screen.dart";
import "../views/dialogs/fund_wallet_dialog.dart";
import "../views/dialogs/generate_wallet_dialog.dart";
import "../views/dialogs/make_transfer_dialog.dart";

final dashboardRecentTransactionProvider = Provider<AllTransaction?>((ref) {
  final history = ref.watch(updatedTransactionHistoryNotifier);
  return history.latestTransaction;
});

final homeProvider = ChangeNotifierProvider((ref) => HomeProvider(ref));

class HomeProvider extends ChangeNotifier {
  final Ref _ref;
  late final ProviderSubscription<AsyncValue<double>> _removeBalanceListener;

  HomeProvider(this._ref) {
    // Keeping page‑view listener
    pageController.addListener(_listenToPageEvents);

    // Subscribing to investmentBalance updates from globalProvider
    _removeBalanceListener = _ref.listen<AsyncValue<double>>(
      globalProvider.select((g) => g.investmentBalance),
      (prev, next) {
        investmentBalance = next.valueOrNull ?? 0.0;
        notifyListeners();
      },
      fireImmediately: true,
    );

    //app‑wide fetches (wallet, investments, etc.)
    _ref.read(dashboardProvider).init();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchRecentTransaction();
    });
  }

  @override
  void dispose() {
    // Clean up both listeners
    _removeBalanceListener.close();
    pageController.removeListener(_listenToPageEvents);
    pageController.dispose();
    super.dispose();
  }

  int currentIndex = 0;
  bool showBalance = false;
  late double investmentBalance;
  GetProfileResponse? userProfile;
  GetBusinessProfileResponse? businessProfile;
  GetWalletResponse? wallet;
  GetLoanStatisticsResponse? loanStatistics;
  late final pageController = PageController();

  final estatementStartDateCtrl = TextEditingController();
  final estatementEndDateCtrl = TextEditingController();
  // Guards to prevent overlapping requests
  bool _isRefreshing = false;
  bool _isFetchingRecent = false;
  // Top-level guarded refresh used by the RefreshIndicator
  Future<void> onRefreshAll() async {
    if (_isRefreshing) return;
    _isRefreshing = true;
    try {
      await _ref.read(transactionHistoryProvider.notifier).loadTransactions();
      await _ref.read(globalProvider.notifier).getLoanDetails();
      await _ref.read(globalProvider.notifier).getLoanBalance();
      await _ref.read(globalProvider.notifier).getInvestmentBalance();
      await refreshWallet(); // already try/catches inside
    } catch (e, st) {
      // friendly message; do NOT rethrow
      // showText("Failed to refresh. Please try again.");
      // log error to your crash service here if desired
    } finally {
      _isRefreshing = false;
    }
  }

  Future<void> refreshWallet() async {
    final walletResponse = await _ref.read(apiServiceProvider).getWallet();
    wallet = walletResponse;
    notifyListeners();
  }

  Future<void> pickEstatementDate(
    BuildContext context,
    TextEditingController controller,
  ) async {
    final now = DateTime.now();
    final initialDate = DateTime.tryParse(controller.text) ?? now;
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: now,
    );
    if (picked != null) {
      controller.text = picked.toIso8601String().substring(0, 10);
      notifyListeners();
    }
  }

  void _listenToPageEvents() {
    currentIndex = pageController.page?.round() ?? 0;
    notifyListeners();
  }

  void onFundWallet() {
    showLendaDialog(
      dialog:
          FundWalletDialog(wallet?.data?.wallet.walletIdAccountNumber ?? ""),
    );
  }

  void onMakeTransfer() {
    showLendaDialog(dialog: const MakeTransferDialog());
  }

  // void onTransferToBank({required bool isIntra}) async {
  //   var provider = _ref.refresh(transferFundsProvider);
  //   provider.transferIsIntra = isIntra;
  //   _ref.read(globalProvider.notifier).repeatedlyCallBalance();
  //   navigator.pushNamed(TransferFundsScreen.routeName);
  // }
  Future<void> onTransferToBank({required bool isIntra}) async {
    var flowProvider = _ref.read(transferFlowProvider.notifier);
    var fundsProvider = _ref.read(transferFundsProvider.notifier);
    await _ref.read(biometricServiceProvider).stopAuthentication();
    // Set initial state for the flow
    fundsProvider.transferIsIntra = isIntra;

    // If intra-bank, skip to account selection or verification step
    if (isIntra) {
      unawaited(navigator.pushNamed(TransferFundsScreen.routeName));
      // flowProvider.currentStep = 1; // Start at account selection
    } else {
      flowProvider.currentStep = 0; // Start at bank selection
      // Navigate to the transfer flow screen
      unawaited(navigator.pushNamed(TransferFlowScreen.routeName));
    }
  }

  void onSeeAll() {
    // navigator.pushNamed(WalletTransactionHistoryScreen.routeName);
    navigator.pushNamed(UpdatedWalletTransactionHistoryScreen.routeName);
  }

  void onBillPayment() {
    // showText("Coming in next release");
    navigator.pushNamed(PayBillsScreen.routeName);
  }

  void onNotifications() {
    // showText("Coming in next release");
    navigator.pushNamed(NotificationsScreen.routeName);
  }

  Future<void> onCompleteProfile() async {
    await navigator.pushNamed(CompleteYourProfileScreen.routeName);
  }

  void onSaveWithArm() {
    showText("coming soon");
    // navigator.pushNamed(
    //   InvestmentPlansScreen.routeName,
    //   arguments: true, // isArm = false
    // ),
    // navigator.pushNamed(PhotoCaptureScreen.routeName);
  }

  void onEarnWithUs() {
    navigator.pushNamed(
      InvestmentPlansScreen.routeName,
      arguments: false, // isArm = false
    );
  }

  void onViewInvestment() {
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
    navigator.pushNamed(
      PayBillsScreen.routeName,
      arguments: BillType.airtime,
    );
  }

  void onBuyData() {
    navigator.pushNamed(
      PayBillsScreen.routeName,
      arguments: BillType.data,
    );
  }

  void onBuyCableTv() {
    navigator.pushNamed(
      PayBillsScreen.routeName,
      arguments: BillType.cableTV,
    );
  }

  void onPayElectricity() {
    navigator.pushNamed(
      PayBillsScreen.routeName,
      arguments: BillType.electricity,
    );
  }

  Future<void> generateEstatement({
    required String startDate,
    required String endDate,
  }) async {
    try {
      showLoading("Generating statement...");
      final apiService = _ref.read(apiServiceProvider);
      final response = await apiService.generateEstatement(
        startDate: startDate,
        endDate: endDate,
      );
      if (response.transactions == null) {
        showErrorText("No statement data found for the selected period.");
        return;
      }
      // You can handle the response here, e.g., open a PDF, show a dialog, etc.
      showText("Statement generated and sent to email successfully.");
    } catch (e) {
      // Close loading if error occurs
      showErrorText("Failed to generate statement: $e");
    }
  }

  Future<void> fetchRecentTransaction() async {
    await _ref.read(updatedTransactionHistoryNotifier).loadTransactions();
  }

  void fetchInvestmentBalance() {
    investmentBalance =
        _ref.watch(globalProvider).investmentBalance.valueOrNull ?? 0.0;
  }
  //   final investments =
  //       await _ref.read(apiServiceProvider).getAllLendwithInvestmentForUser();
  //   investmentBalance = investments
  //       .where((investment) => investment.investmentStatus == "ACTIVE")
  //       .map((investment) => investment.redemptionAmount ?? 0.0)
  //       .reduce((a, b) => a + b);
  //   notifyListeners();
  // }
}
