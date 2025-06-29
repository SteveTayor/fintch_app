import "package:flutter/material.dart";

import "../../enum/loan_type.dart";
import "loan_action_chip.dart";

class LoanAndGuarantorChips extends StatelessWidget {
  const LoanAndGuarantorChips({
    super.key,
    required this.selectedTab,
    required this.onChanged,
  });

  final LoanTabType selectedTab;
  final ValueChanged<LoanTabType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          LoanActionChip(
            text: "Loan",
            textColor: selectedTab == LoanTabType.loan
                ? Color(0xFF054B99)
                : Color(0xFFA0A3BD),
            onTap: () => onChanged(LoanTabType.loan),
          ),
          const SizedBox(width: 12),
          LoanActionChip(
            text: "Guarantor",
            textColor: selectedTab == LoanTabType.guarantor
                ? Color(0xFF054B99)
                : Color(0xFFA0A3BD),
            onTap: () => onChanged(LoanTabType.guarantor),
          ),
        ],
      ),
    );
  }
}
