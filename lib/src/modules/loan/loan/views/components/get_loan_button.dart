import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/providers/global_provider.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../../guarantor/add_guarantors/views/add_guarantors_screen.dart";
import "../../providers/loan_provider.dart";

class GetLoanButton extends ConsumerWidget {
  const GetLoanButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(globalProvider);
    final gp = ref.read(globalProvider.notifier);
    final provider = ref.read(loanProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: AppFutureBuilder(
        state: state.guarantors,
        onRefreshOrTryAgain: gp.getGuarantors,
        loading: const AppElevatedButton(
          text: "Loading...",
          shape: StadiumBorder(),
          fixedSize: Size.fromHeight(45),
        ),
        empty: AppElevatedButton(
          text: "Get Loan",
          shape: const StadiumBorder(),
          fixedSize: const Size.fromHeight(45),
          onPressed: () {
            showText("You don't have any guarantors yet");
            navigator.pushNamed(AddGuarantorsScreen.routeName);
          },
        ),
        onData: (guarantors) {
          return AppElevatedButton(
            text: "Get Loan",
            shape: const StadiumBorder(),
            fixedSize: const Size.fromHeight(45),
            onPressed: () => provider.onGetLoan(guarantors),
          );
        },
      ),
    );
  }
}
