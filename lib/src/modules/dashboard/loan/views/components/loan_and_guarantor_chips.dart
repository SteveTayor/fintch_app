import "../loan_view.dart";
import "package:flutter/material.dart";

import "loan_action_chip.dart";

class LoanAndGuarantorChips extends StatelessWidget {
  const LoanAndGuarantorChips({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24, left: 16),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          LoanActionChip(
            text: "Loan",
            textColor: const Color(0xFF054B99),
            onTap: () {},
          ),
          const SizedBox(width: 10),
          LoanActionChip(
            text: "Guarantor",
            textColor: const Color(0xFFA0A3BD),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
