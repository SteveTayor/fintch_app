import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../services/api/models/get_banks_response.dart";
import "../../services/api/models/loan/get_loan_balance_response.dart";
import "../../services/api/models/loan/get_loan_details_response.dart";
import "../../services/api/models/loan/get_loan_statistics_response.dart";
import "../../services/api/models/loan/guarantor_model.dart";
import "../../services/api/models/loan/loan_record_model.dart";
import "../../services/api/models/profile/get_profile_response.dart";
import "../../services/api/models/transfer/get_sender_account_response.dart";

class GlobalState {
  final AsyncValue<SenderAccount?> walletBalance;
  final AsyncValue<GetProfileResponse?> profileDetails;
  final AsyncValue<GetLoanDetailsResponse?> loanProfileDetails;
  final AsyncValue<List<GuarantorModel>> guarantors;
  final AsyncValue<List<LoanRecordModel>> loans;

  /// this is the same as [loans], I just don't want the UI to be updated
  /// when I call it
  final AsyncValue<List<LoanRecordModel>> pendingLoans;
  final AsyncValue<GetLoanStatisticsResponse?> loanStatistics;
  final AsyncValue<GetLoanBalanceResponse?> loanBalance;
  final AsyncValue<List<Bank>> banks;
  final AsyncValue<double> investmentBalance;

  GlobalState({
    this.walletBalance = const AsyncData(null),
    this.profileDetails = const AsyncData(null),
    this.loanProfileDetails = const AsyncData(null),
    this.guarantors = const AsyncData([]),
    this.loans = const AsyncData([]),
    this.pendingLoans = const AsyncData([]),
    this.loanStatistics = const AsyncData(null),
    this.banks = const AsyncData([]),
    this.loanBalance = const AsyncData(null),
    this.investmentBalance = const AsyncData(0.0),
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is GlobalState &&
        other.walletBalance == walletBalance &&
        other.profileDetails == profileDetails &&
        other.loanProfileDetails == loanProfileDetails &&
        other.guarantors == guarantors &&
        other.loans == loans &&
        other.pendingLoans == pendingLoans &&
        other.loanStatistics == loanStatistics &&
        other.banks == banks &&
        other.loanBalance == loanBalance &&
        other.investmentBalance == investmentBalance;
  }

  @override
  int get hashCode =>
      walletBalance.hashCode ^
      profileDetails.hashCode ^
      loanProfileDetails.hashCode ^
      guarantors.hashCode ^
      loans.hashCode ^
      pendingLoans.hashCode ^
      loanStatistics.hashCode ^
      banks.hashCode ^
      loanBalance.hashCode ^
      investmentBalance.hashCode;

  GlobalState copyWith({
    AsyncValue<SenderAccount?>? walletBalance,
    AsyncValue<GetProfileResponse?>? profileDetails,
    AsyncValue<GetLoanDetailsResponse?>? loanProfileDetails,
    AsyncValue<List<GuarantorModel>>? guarantors,
    AsyncValue<List<LoanRecordModel>>? loans,
    AsyncValue<List<LoanRecordModel>>? pendingLoans,
    AsyncValue<GetLoanStatisticsResponse?>? loanStatistics,
    AsyncValue<List<Bank>>? banks,
    AsyncValue<GetLoanBalanceResponse?>? loanBalance,
    AsyncValue<double>? investmentBalance,
  }) {
    return GlobalState(
      walletBalance: walletBalance ?? this.walletBalance,
      profileDetails: profileDetails ?? this.profileDetails,
      loanProfileDetails: loanProfileDetails ?? this.loanProfileDetails,
      guarantors: guarantors ?? this.guarantors,
      loans: loans ?? this.loans,
      pendingLoans: pendingLoans ?? this.pendingLoans,
      loanStatistics: loanStatistics ?? this.loanStatistics,
      banks: banks ?? this.banks,
      loanBalance: loanBalance ?? this.loanBalance,
      investmentBalance: investmentBalance ?? this.investmentBalance,
    );
  }
}
