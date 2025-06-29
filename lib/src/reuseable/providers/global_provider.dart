import "dart:async";
import "dart:developer";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../modules/home/home/providers/home_provider.dart";
import "../../services/api/api_service.dart";
import "../models/global_state.dart";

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

  void repeatedlyCallBalance() {
    _getWalletBalance();
    // Timer.periodic(
    //   const Duration(seconds: 2),
    //   // then call this function every two seconds
    //   (t) => _getWalletBalance(),
    // );
  }

  Future<void> _getWalletBalance() async {
    try {
      var accountNumber =
          _ref.read(homeProvider).wallet.data!.wallet.walletIdAccountNumber;
      var res = await _service.getWalletBalance(accountNumber);
      state = state.copyWith(walletBalance: AsyncData(res.walletBalance));
    } catch (e) {
      log("Error from fetching balance $e");
      // state = state.copyWith(walletBalance: AsyncError(e, s));
    }
  }

  Future<void> getLoanDetails() async {
    try {
      var res = await _service.getLoanDetails();
      state = state.copyWith(profileDetails: AsyncData(res!));
    } catch (e, s) {
      state = state.copyWith(profileDetails: AsyncError(e, s));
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
