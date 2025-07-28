import "package:flutter/material.dart";
import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/date_time_extension.dart";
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
            onTap: () => context.push(
              LoanDetailScreen(
                id: record.id,
              ),
            ),
            leading: AppSvgImage(AppAssets.loanPendingBox),
            title: Text(
              record.reason,
              style: context.textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF14142B),
                fontWeight: FontWeight.w600,
              ),
            ),
            subtitle: Text(record.approvalStatus.capitalizeFirstLetter),
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 4,
              children: [
                Text(
                  "₦${record.amount.toString().formatMoney}",
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: const Color(0xFF14142B),
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Text(
                  record.dateOfApproval?.formatTimeForUser ??
                      "Not yet approved",
                  // "@ ${record.interest}%",
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
