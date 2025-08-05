import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../services/api/models/loan/get_loan_summary_response.dart";

class RequestNewLoanState {
  final List<String> durationOptions;
  final String? loanType;
  final String? loanDuration;
  final String? reason;
  final bool canPop;
  final AsyncValue<GetLoanSummaryResponse?> summary;

  const RequestNewLoanState({
    this.durationOptions = const [],
    this.loanType,
    this.loanDuration,
    this.reason,
    this.canPop = true,
    this.summary = const AsyncData(null),
  });

  RequestNewLoanState copyWith({
    List<String>? durationOptions,
    String? loanType,
    String? loanDuration,
    String? reason,
    bool? canPop,
    AsyncValue<GetLoanSummaryResponse?>? summary,
  }) {
    return RequestNewLoanState(
      durationOptions: durationOptions ?? this.durationOptions,
      loanType: loanType ?? this.loanType,
      loanDuration: loanDuration ?? this.loanDuration,
      reason: reason ?? this.reason,
      canPop: canPop ?? this.canPop,
      summary: summary ?? this.summary,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is RequestNewLoanState &&
        other.durationOptions == durationOptions &&
        other.loanType == loanType &&
        other.loanDuration == loanDuration &&
        other.reason == reason &&
        other.canPop == canPop &&
        other.summary == summary;
  }

  @override
  int get hashCode =>
      durationOptions.hashCode ^
      loanType.hashCode ^
      loanDuration.hashCode ^
      reason.hashCode ^
      canPop.hashCode ^
      summary.hashCode;
}
