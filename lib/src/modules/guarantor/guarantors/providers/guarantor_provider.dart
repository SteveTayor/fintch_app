import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../services/api/models/loan/guarantor_model.dart";
import "../../add_guarantors/views/add_guarantors_screen.dart";
import "../../view_guarantor/views/view_guarantor_screen.dart";

final guarantorProvider = Provider((ref) => GuarantorProvider());

class GuarantorProvider {
  void onGuarantorTapped(GuarantorModel guarantor) {
    navigator.context.push(ViewGuarantorScreen(guarantor));
  }

  void onAddGuarantor() {
    navigator.pushNamed(AddGuarantorsScreen.routeName);
  }
}
