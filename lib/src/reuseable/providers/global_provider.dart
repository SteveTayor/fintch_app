import "dart:async";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../modules/home/home/providers/home_provider.dart";
import "../../services/api/api_service.dart";
import "../models/global_state.dart";

final globalProvider = StateNotifierProvider<GlobalProvider, GlobalState>(
  (ref) => GlobalProvider(
    GlobalState(
      walletBalance: const AsyncData(null),
      loanDetails: const AsyncData(null),
      banks: const AsyncData([]),
    ),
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
    } catch (e, s) {
      state = state.copyWith(walletBalance: AsyncError(e, s));
    }
  }

  Future<void> getLoanDetails() async {
    try {
      var res = await _service.getLoanDetails();
      state = state.copyWith(loanDetails: AsyncData(res!));
    } catch (e, s) {
      state = state.copyWith(loanDetails: AsyncError(e, s));
    }
  }

  Future<void> getGuarantors() async {
    try {
      var res = await _service.getLoanDetails();
      state = state.copyWith(loanDetails: AsyncData(res!));
    } catch (e, s) {
      state = state.copyWith(loanDetails: AsyncError(e, s));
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
