import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../services/api/models/get_banks_response.dart";
import "../../services/api/models/loan/get_loan_balance_response.dart";
import "../../services/api/models/loan/get_loan_details_response.dart";
import "../../services/api/models/loan/get_loan_statistics_response.dart";
import "../../services/api/models/loan/guarantor_model.dart";
import "../../services/api/models/loan/loan_record_model.dart";
import "../../services/api/models/wallet/get_wallet_balance_response.dart";

class GlobalState {
  final AsyncValue<WalletBalance?> walletBalance;
  final AsyncValue<GetLoanDetailsResponse?> profileDetails;
  final AsyncValue<List<GuarantorModel>> guarantors;
  final AsyncValue<List<LoanRecordModel>> loans;

  /// this is the same as [loans], I just don't want the UI to be updated
  /// when I call it
  final AsyncValue<List<LoanRecordModel>> pendingLoans;
  final AsyncValue<GetLoanStatisticsResponse?> loanStatistics;
  final AsyncValue<GetLoanBalanceResponse?> loanBalance;
  final AsyncValue<List<Bank>> banks;

  GlobalState({
    this.walletBalance = const AsyncData(null),
    this.profileDetails = const AsyncData(null),
    this.guarantors = const AsyncData([]),
    this.loans = const AsyncData([]),
    this.pendingLoans = const AsyncData([]),
    this.loanStatistics = const AsyncData(null),
    this.banks = const AsyncData([]),
    this.loanBalance = const AsyncData(null),
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GlobalState &&
        other.walletBalance == walletBalance &&
        other.profileDetails == profileDetails &&
        other.guarantors == guarantors &&
        other.loans == loans &&
        other.pendingLoans == pendingLoans &&
        other.loanStatistics == loanStatistics &&
        other.banks == banks && 
        other.loanBalance== loanBalance;
  }

  @override
  int get hashCode =>
      walletBalance.hashCode ^
      profileDetails.hashCode ^
      guarantors.hashCode ^
      loans.hashCode ^
      pendingLoans.hashCode ^
      loanStatistics.hashCode ^
      banks.hashCode ^ 
      loanBalance.hashCode;

  GlobalState copyWith({
    AsyncValue<WalletBalance?>? walletBalance,
    AsyncValue<GetLoanDetailsResponse?>? profileDetails,
    AsyncValue<List<GuarantorModel>>? guarantors,
    AsyncValue<List<LoanRecordModel>>? loans,
    AsyncValue<List<LoanRecordModel>>? pendingLoans,
    AsyncValue<GetLoanStatisticsResponse?>? loanStatistics,
    AsyncValue<List<Bank>>? banks,
     AsyncValue<GetLoanBalanceResponse?>? loanBalance,
  }) {
    return GlobalState(
      walletBalance: walletBalance ?? this.walletBalance,
      profileDetails: profileDetails ?? this.profileDetails,
      guarantors: guarantors ?? this.guarantors,
      loans: loans ?? this.loans,
      pendingLoans: pendingLoans ?? this.pendingLoans,
      loanStatistics: loanStatistics ?? this.loanStatistics,
      banks: banks ?? this.banks,
      loanBalance: loanBalance?? this.loanBalance,
    );
  }
}
