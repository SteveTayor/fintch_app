import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../services/api/models/get_banks_response.dart";
import "../../services/api/models/loan/get_loan_details_response.dart";
import "../../services/api/models/loan/guarantor_model.dart";
import "../../services/api/models/loan/loan_record_model.dart";
import "../../services/api/models/wallet/get_wallet_balance_response.dart";

class GlobalState {
  final AsyncValue<WalletBalance?> walletBalance;
  final AsyncValue<GetLoanDetailsResponse?> profileDetails;
  final AsyncValue<List<GuarantorModel>> guarantors;
  final AsyncValue<List<LoanRecordModel>> loans;
  final AsyncValue<List<Bank>> banks;

  GlobalState({
    required this.walletBalance,
    required this.profileDetails,
    required this.guarantors,
    required this.loans,
    required this.banks,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GlobalState &&
        other.walletBalance == walletBalance &&
        other.profileDetails == profileDetails &&
        other.guarantors == guarantors &&
        other.loans == loans &&
        other.banks == banks;
  }

  @override
  int get hashCode =>
      walletBalance.hashCode ^
      profileDetails.hashCode ^
      guarantors.hashCode ^
      loans.hashCode ^
      banks.hashCode;

  GlobalState copyWith({
    AsyncValue<WalletBalance?>? walletBalance,
    AsyncValue<GetLoanDetailsResponse?>? profileDetails,
    AsyncValue<List<GuarantorModel>>? guarantors,
    AsyncValue<List<LoanRecordModel>>? loans,
    AsyncValue<List<Bank>>? banks,
  }) {
    return GlobalState(
      walletBalance: walletBalance ?? this.walletBalance,
      profileDetails: profileDetails ?? this.profileDetails,
      guarantors: guarantors ?? this.guarantors,
      loans: loans ?? this.loans,
      banks: banks ?? this.banks,
    );
  }
}
