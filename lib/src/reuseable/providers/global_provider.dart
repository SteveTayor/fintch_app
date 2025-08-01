import "dart:async";
import "dart:developer";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../modules/home/home/providers/home_provider.dart";
import "../../services/api/api_service.dart";
import "../models/global_state.dart";
import "../utils/exceptions/trade_lenda_exception.dart";

final globalProvider = StateNotifierProvider<GlobalProvider, GlobalState>(
  (ref) => GlobalProvider(
    GlobalState(),
    ref.read(apiServiceProvider),
    ref,
  ),
);

class GlobalProvider extends StateNotifier<GlobalState> {
  final ApiService _service;
  final Ref _ref;
  GlobalProvider(super._state, this._service, this._ref);

  Timer? _balanceTimer;

  void repeatedlyCallBalance() {
    _getWalletBalance();
    getInvestmentBalance();

    _balanceTimer?.cancel(); // cancel if already exists
    _balanceTimer = Timer.periodic(
      const Duration(seconds: 40),
      (t) {
        _getWalletBalance();
        // getInvestmentBalance();
      },
    );
  }

  @override
  void dispose() {
    _balanceTimer?.cancel();
    super.dispose();
  }

  Future<void> _getWalletBalance() async {
    try {
      final walletData = _ref.read(homeProvider).wallet?.data;
      if (walletData == null) return;
      final accountNumber = walletData.wallet.walletIdAccountNumber;
      var res = await _service.getSenderAccount(accountNumber);
      state = state.copyWith(walletBalance: AsyncData(res.data));
      _ref.read(homeProvider).wallet = await _service.getWallet();
      if (_ref.read(homeProvider).wallet!.error) {
        throw TradeLendaException(
          "We couldn't get your wallet. "
          "Please contact support@tradelenda.com for assistance",
        );
      }
      // Or if you prefer a method, expose something like:
      // _ref.read(homeProvider).updateWalletBalance(res.data.balance);
    } catch (e) {
      log("Error from fetching balance $e");
      // state = state.copyWith(walletBalance: AsyncError(e, s));
    }
  }

  Future<void> getInvestmentBalance() async {
    try {
      final investments = await _service.getAllLendwithInvestmentForUser();

      // Safely handle zero ACTIVE investments
      final activeReturns = investments
          .where((inv) => inv.investmentStatus == "ACTIVE")
          .map((inv) => inv.totalReturn ?? 0.0)
          .toList();

      final balance =
          activeReturns.isEmpty ? 0.0 : activeReturns.reduce((a, b) => a + b);

      // Push the new AsyncData into state
      state = state.copyWith(investmentBalance: AsyncData(balance));
    } catch (e, st) {
      log("Error fetching investment balance", error: e, stackTrace: st);

      // Even on failure, we provide a 0.0 AsyncData so the UI can render
      state = state.copyWith(investmentBalance: const AsyncData(0.0));
    }
  }

  Future<void> getProfileDetails() async {
    try {
      var res = await _service.getProfile();
      state = state.copyWith(profileDetails: AsyncData(res));
    } catch (e, s) {
      state = state.copyWith(profileDetails: AsyncError(e, s));
      log("getLoanDetails error: $e");
    }
  }

  Future<void> getLoanDetails() async {
    try {
      var res = await _service.getLoanDetails();
      if (res == null) {
        throw Exception("Loan details returned null");
      }
      state = state.copyWith(loanProfileDetails: AsyncData(res));
    } catch (e, s) {
      state = state.copyWith(loanProfileDetails: AsyncError(e, s));
      log("getLoanDetails error: $e");
    }
  }

  Future<void> getGuarantors() async {
    try {
      state = state.copyWith(guarantors: const AsyncLoading());
      var res = await _service.getGuarantors();
      state = state.copyWith(guarantors: AsyncData(res));
    } catch (e, s) {
      state = state.copyWith(guarantors: AsyncError(e, s));
      log("getGuarantors error: $e");
    }
  }

  Future<void> getLoans() async {
    try {
      state = state.copyWith(loans: const AsyncLoading());
      var res = await _service.getLoans();
      state = state.copyWith(loans: AsyncData(res));
    } catch (e, s) {
      state = state.copyWith(loans: AsyncError(e, s));
      log("getLoans error: $e");
    }
  }

  Future<void> getPendingLoans() async {
    try {
      var res = await _service.getLoans();
      state = state.copyWith(pendingLoans: AsyncData(res));
      state = state.copyWith(loans: AsyncData(res));
    } catch (e, s) {
      state = state.copyWith(pendingLoans: AsyncError(e, s));
    }
  }

  Future<void> getLoanStatistics() async {
    try {
      var res = await _service.getLoanStatistics();
      state = state.copyWith(loanStatistics: AsyncData(res));
    } catch (e, s) {
      state = state.copyWith(loanStatistics: AsyncError(e, s));
    }
  }

  Future<void> getLoanBalance() async {
    try {
      var res = await _service.getLoanBalance();
      state = state.copyWith(loanBalance: AsyncData(res));
    } catch (e, s) {
      state = state.copyWith(loanBalance: AsyncError(e, s));
      log("getLoanBalance error: $e");
    }
  }

  Future<void> getBanks() async {
    try {
      state = state.copyWith(banks: const AsyncLoading());
      var res = await _service.getBanks();
      state = state.copyWith(banks: AsyncData(res.banks!));
    } catch (e, s) {
      state = state.copyWith(banks: AsyncError(e, s));
    }
  }
}
