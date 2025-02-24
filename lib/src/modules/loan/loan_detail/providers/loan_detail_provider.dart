import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/loan/get_loan_by_id_response.dart";
import "../../offer_letter/providers/offer_letter_provider.dart";
import "../../offer_letter/views/offer_letter_screen.dart";

final loanDetailProvider = StateNotifierProvider.family<LoanDetailProvider,
    AsyncValue<GetLoanByIdResponse?>, String>(
  (ref, loanId) => LoanDetailProvider(
    const AsyncData(null),
    ref.read(apiServiceProvider),
    ref,
  )..loanId = loanId,
);

class LoanDetailProvider
    extends StateNotifier<AsyncValue<GetLoanByIdResponse?>> {
  final ApiService _service;
  final Ref _ref;
  LoanDetailProvider(super._state, this._service, this._ref);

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

  Future<void> onViewOfferLetter(GetLoanByIdResponse record) async {
    await navigator.context.push(OfferLetterScreen(record));
    var _ = _ref.refresh(offerLetterProvider);
  }
}
