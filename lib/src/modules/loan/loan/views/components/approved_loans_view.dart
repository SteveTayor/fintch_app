import "package:flutter/material.dart";
import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../services/api/models/loan/loan_record_model.dart";
import "../../../loan_detail/views/loan_detail_screen.dart";

class ApprovedLoansView extends StatelessWidget {
  const ApprovedLoansView(
    this.activeLoans,
    this.onRefresh, {
    super.key,
  });

  final List<LoanRecordModel> activeLoans;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        itemCount: activeLoans.length,
        itemBuilder: (context, index) {
          var record = activeLoans[index];

          return ListTile(
            onTap: () => context.push(LoanDetailScreen(record)),
            leading: AppSvgImage(AppAssets.loanBoxIcon),
            title: Text(record.reason),
            subtitle: Text(record.amount.toString().formatMoney),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(record.approvalStatus.capitalizeFirstLetter),
                Text(
                  "${record.loanTenor} "
                  "@ ${record.interest}%",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
