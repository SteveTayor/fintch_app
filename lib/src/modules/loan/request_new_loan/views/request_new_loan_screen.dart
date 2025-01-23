import "package:flutter/material.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/curved_box.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../profiles/next_of_kin_info/views/components/profile_setup_page_indicator.dart";
import "../../loan_transaction/views/loan_transaction_screen.dart";

class RequestNewLoanScreen extends StatelessWidget {
  static const routeName = "/request_new_loan";
  const RequestNewLoanScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const ProfileSetupPageIndicator(0, total: 3),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: CurvedBox(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "Request New  Loan",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: context.textTheme.headlineSmall!.fontSize,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 16),
                      child: Text(
                        "To apply for a loan, please complete the form below. "
                        "If approved, you will recieved a "
                        "loan offer and the loan "
                        "term will begin once the money has been deposted into "
                        "your account. You will be notified of "
                        "your approval status",
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const AppTextField(
            label: "Email Address",
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Amount",
              keyboardType: TextInputType.number,
            ),
          ),
          AppTextFieldDropdown(
            label: "Loan Duration",
            value: "Select Duration",
            items: const ["Select Duration"],
            onChanged: (v) {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "Loan Type",
              value: "Select Type",
              items: const ["Select Type"],
              onChanged: (v) {},
            ),
          ),
          AppTextField(
            label: "Interest Rate (Monthly)",
            controller: TextEditingController(text: "6%"),
            readOnly: true,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "Reason",
              value: "Select Reason",
              items: const ["Select Reason"],
              onChanged: (v) {},
            ),
          ),
          AppTextField(
            label: "Payback Amount",
            controller: TextEditingController(text: "N31,800.00"),
            readOnly: true,
          ),
          const Padding(
            padding: EdgeInsets.only(left: 4),
            child: Text("Payback plan"),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 8, bottom: 16, left: 4),
            child: Text(
              "Amount to be paid monthly: N31, 800.00\n"
              "Total interestrate: 6%\n"
              "APR: 6%",
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 4),
            child: Text("Thursday, December 12,2024"),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 32),
            child: AppElevatedButton(
              text: "Submit",
              shape: const StadiumBorder(),
              onPressed: () =>
                  navigator.pushNamed(LoanTransactionScreen.routeName),
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
