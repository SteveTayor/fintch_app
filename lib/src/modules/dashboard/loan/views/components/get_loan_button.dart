import "package:flutter/material.dart";

import "../../../../../reuseable/components/buttons/app_elevated_button.dart";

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
        onPressed: () {},
      ),
    );
  }
}
