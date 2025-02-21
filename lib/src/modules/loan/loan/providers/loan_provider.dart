import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/models/loan/guarantor_model.dart";
import "../../../guarantor/guarantors/views/guarantors_screen.dart";
import "../../request_new_loan/views/request_new_loan_screen.dart";

final loanProvider = Provider((ref) => LoanProvider());

class LoanProvider {
  void onGetLoan(List<GuarantorModel> guarantors) {
    var approvedGuarantors =
        guarantors.where((guarantor) => guarantor.status == "accepted");
    if (approvedGuarantors.isEmpty) {
      showText("You don't have any approved guarantors yet");
      navigator.pushNamed(GuarantorsScreen.routeName);
      return;
    }
    navigator.pushNamed(RequestNewLoanScreen.routeName);
  }
}
