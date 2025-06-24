import "package:flutter/material.dart";
import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../services/api/models/loan/loan_record_model.dart";
import "../../../loan_detail/views/loan_detail_screen.dart";

class PendingLoansView extends StatelessWidget {
  const PendingLoansView(
    this.pendingLoans,
    this.onRefresh, {
    super.key,
  });

  final List<LoanRecordModel> pendingLoans;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    if (pendingLoans.isEmpty) {
      return const Center(child: Text("No pending loans"));
    }
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.builder(
        itemCount: pendingLoans.length,
        itemBuilder: (context, index) {
          var record = pendingLoans[index];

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
