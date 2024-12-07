import "package:flutter/material.dart";

import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../request_new_loan/views/request_new_loan_screen.dart";

class GetLoanButton extends StatelessWidget {
  const GetLoanButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: AppElevatedButton(
        text: "Get Loan",
        shape: const StadiumBorder(),
        fixedSize: const Size.fromHeight(45),
        onPressed: () => navigator.pushNamed(RequestNewLoanScreen.routeName),
      ),
    );
  }
}
