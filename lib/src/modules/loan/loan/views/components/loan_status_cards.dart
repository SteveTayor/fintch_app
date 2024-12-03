import "package:flutter/material.dart";

import "../../../../../configs/app_assets.dart";
import "../../../../../configs/theme/app_colors.dart";
import "loan_status_card.dart";

class LoanStatusCards extends StatelessWidget {
  const LoanStatusCards({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            LoanStatusCard(
              text: "Approved",
              amount: "0.00",
              icon: AppAssets.loanApprovedBox,
              backgroundImage: AppAssets.loanBalanceBg1,
            ),
            LoanStatusCard(
              text: "Pending",
              amount: "0.00",
              icon: AppAssets.loanPendingBox,
              backgroundImage: AppAssets.loanBalanceBg2,
            ),
            LoanStatusCard(
              text: "Paid",
              textColor: AppColors.black,
              amount: "0.00",
              icon: AppAssets.loanPaidBox,
              backgroundImage: AppAssets.loanBalanceBg3,
            ),
          ],
        ),
      ),
    );
  }
}
