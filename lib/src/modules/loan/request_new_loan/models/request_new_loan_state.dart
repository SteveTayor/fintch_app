import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../services/api/models/loan/get_loan_summary_response.dart";

class RequestNewLoanState {
  final String? loanType;
  final String? loanDuration;
  final String? reason;
  final bool canPop;
  final AsyncValue<GetLoanSummaryResponse?> summary;

  RequestNewLoanState({
    this.loanType,
    this.loanDuration,
    this.reason,
    this.canPop = true,
    this.summary = const AsyncData(null),
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RequestNewLoanState &&
        other.loanType == loanType &&
        other.loanDuration == loanDuration &&
        other.reason == reason &&
        other.canPop == canPop &&
        other.summary == summary;
  }

  @override
  int get hashCode =>
      loanType.hashCode ^
      loanDuration.hashCode ^
      reason.hashCode ^
      canPop.hashCode ^
      summary.hashCode;

  RequestNewLoanState copyWith({
    String? loanType,
    String? loanDuration,
    String? reason,
    bool? canPop,
    AsyncValue<GetLoanSummaryResponse?>? summary,
  }) {
    return RequestNewLoanState(
      loanType: loanType ?? this.loanType,
      loanDuration: loanDuration ?? this.loanDuration,
      reason: reason ?? this.reason,
      canPop: canPop ?? this.canPop,
      summary: summary ?? this.summary,
    );
  }
}
