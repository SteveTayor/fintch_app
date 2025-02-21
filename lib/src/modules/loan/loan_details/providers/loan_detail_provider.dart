import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/loan/get_loan_by_id_response.dart";

final loanDetailProvider = StateNotifierProvider.family<LoanDetailProvider,
    AsyncValue<GetLoanByIdResponse?>, String>(
  (ref, loanId) => LoanDetailProvider(
    const AsyncData(null),
    ref.read(apiServiceProvider),
  )..loanId = loanId,
);

class LoanDetailProvider
    extends StateNotifier<AsyncValue<GetLoanByIdResponse?>> {
  final ApiService _service;
  LoanDetailProvider(super._state, this._service);

  late String loanId;

  Future<void> getLoanDetail() async {
    try {
      state = const AsyncLoading();
      var res = await _service.getLoanById(loanId);
      state = AsyncData(res);
    } catch (e, s) {
      state = AsyncError(e, s);
      showError(e);
    }
  }
}
