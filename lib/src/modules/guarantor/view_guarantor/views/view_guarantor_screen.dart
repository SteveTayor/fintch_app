import "package:flutter/material.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../services/api/models/loan/guarantor_model.dart";
import "../../../invest/payment_summary/views/components/summary_key_value.dart";

class ViewGuarantorScreen extends StatelessWidget {
  const ViewGuarantorScreen(this.guarantor, {super.key});

  final GuarantorModel guarantor;

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: AppBarText(
            "${guarantor.firstName.capitalizeFirstLetter} "
            "${guarantor.lastName.capitalizeFirstLetter} ",
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          children: [
            SummaryKeyValue("Title", guarantor.title),
            SummaryKeyValue("Email", guarantor.email),
            SummaryKeyValue("Phone Number", guarantor.phoneNumber),
            SummaryKeyValue("Status", guarantor.status),
            SummaryKeyValue(
                "Created At", guarantor.createdAt.formatDateForUser),
            SummaryKeyValue(
                "Updated At", guarantor.updatedAt.formatDateForUser),
            SummaryKeyValue("Address", guarantor.address ?? "not available"),
            SummaryKeyValue("City", guarantor.city ?? "not available"),
            SummaryKeyValue("State", guarantor.state ?? "not available"),
            SummaryKeyValue("Country", guarantor.country ?? "not available"),
            SummaryKeyValue(
              "Occupation",
              guarantor.occupation ?? "not available",
            ),
            SummaryKeyValue(
              "Role In Company",
              guarantor.roleInCompany ?? "not available",
            ),
          ],
        ),
      ),
    );
  }
}
