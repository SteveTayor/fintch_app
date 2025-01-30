import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../services/api/models/get_banks_response.dart";
import "../../services/api/models/get_wallet_balance_response.dart";

class GlobalState {
  final AsyncValue<WalletBalance?> walletBalance;
  final AsyncValue<List<Banks>> banks;

  GlobalState({required this.walletBalance, required this.banks});

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GlobalState &&
        other.walletBalance == walletBalance &&
        other.banks == banks;
  }

  @override
  int get hashCode => walletBalance.hashCode ^ banks.hashCode;

  GlobalState copyWith({
    AsyncValue<WalletBalance?>? walletBalance,
    AsyncValue<List<Banks>>? banks,
  }) {
    return GlobalState(
      walletBalance: walletBalance ?? this.walletBalance,
      banks: banks ?? this.banks,
    );
  }
}
