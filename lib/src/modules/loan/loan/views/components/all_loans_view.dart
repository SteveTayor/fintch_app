import "package:flutter/material.dart";
import "../../../../../configs/app_assets.dart";
import "../../../../../reuseable/components/app_svg_image.dart";
import "../../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../../services/api/models/loan/loan_record_model.dart";
import "../../../loan_details/views/loan_details_screen.dart";

class AllLoansView extends StatelessWidget {
  const AllLoansView(this.loanRecords, {super.key});

  final List<LoanRecordModel> loanRecords;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: loanRecords.length,
      itemBuilder: (context, index) {
        var record = loanRecords[index];

        return ListTile(
          onTap: () => context.push(LoanDetailsScreen(record)),
          leading: AppSvgImage(AppAssets.loanBoxIcon),
          title: Text(record.loanType),
          subtitle: Text(record.amount.toString().formatMoney),
          trailing: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(record.status.capitalizeFirstLetter),
              Text(
                "${record.loanTenor} "
                "@ ${record.interest}%",
              ),
            ],
          ),
        );
      },
    );
  }
}
