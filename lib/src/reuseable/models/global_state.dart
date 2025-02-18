import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../services/api/models/get_banks_response.dart";
import "../../services/api/models/loan/get_loan_details_response.dart";
import "../../services/api/models/wallet/get_wallet_balance_response.dart";

class GlobalState {
  final AsyncValue<WalletBalance?> walletBalance;
  final AsyncValue<GetLoanDetailsResponse?> loanDetails;
  final AsyncValue<List<Banks>> banks;

  GlobalState({
    required this.walletBalance,
    required this.loanDetails,
    required this.banks,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GlobalState &&
        other.walletBalance == walletBalance &&
        other.loanDetails == loanDetails &&
        other.banks == banks;
  }

  @override
  int get hashCode =>
      walletBalance.hashCode ^ loanDetails.hashCode ^ banks.hashCode;

  GlobalState copyWith({
    AsyncValue<WalletBalance?>? walletBalance,
    AsyncValue<GetLoanDetailsResponse?>? loanDetails,
    AsyncValue<List<Banks>>? banks,
  }) {
    return GlobalState(
      walletBalance: walletBalance ?? this.walletBalance,
      loanDetails: loanDetails ?? this.loanDetails,
      banks: banks ?? this.banks,
    );
  }
}
