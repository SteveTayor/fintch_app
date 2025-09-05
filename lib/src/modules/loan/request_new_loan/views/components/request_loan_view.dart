import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/curved_box.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../../../home/transfer_funds/providers/currency_input_formatter.dart";
import "../../providers/request_new_loan_provider.dart";

class RequestLoanView extends ConsumerWidget {
  const RequestLoanView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(requestNewLoanProvider);
    final provider = ref.read(requestNewLoanProvider.notifier);

    return Form(
      key: provider.formKey,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: CurvedBox(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "To apply for a loan, please complete "
                      "the form below. "
                      "If approved, you will recieve a "
                      "loan offer and the loan "
                      "term will begin once the money has "
                      "been deposted into "
                      "your account. You will be notified of "
                      "your approval status",
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
          ),
          AppTextField(
            label: "Email address",
            hintText: "email@example.com",
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: Validator.instance.validateEmail,
            controller: provider.emailCtrl,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Amount",
              hintText: "Enter Amount",
              keyboardType: TextInputType.number,
              controller: provider.amountCtrl,
              inputFormatters: [CurrencyTextInputFormatter()],
              validator: (val) {
                final cleaned = val?.replaceAll(",", "").trim() ?? "";
                final amount = double.tryParse(cleaned) ?? 0;
                if (amount < 50000) return "Minimum loan amount is ₦50,000";
                return Validator.instance.vaildateString(val);
              },
            ),
          ),

          AppTextFieldDropdown(
            label: "Loan Duration",
            hintText: "Select Duration",
            value: state.loanDuration,
            items: state.durationOptions,
            validator: Validator.instance.vaildateString,
            onChanged: provider.onLoanDurationChanged,
          ),
          
          // AppTextFieldDropdown(
          //   label: "Loan Duration",
          //   hintText: "Select Duration",
          //   value: state.loanDuration,
          //   items: const [
          //     "30 Days",
          //     "60 Days",
          //     "90 Days",
          //     "120 Days",
          //     "150 Days",
          //     "180 Days",
          //     "210 Days",
          //   ],
          //   validator: Validator.instance.vaildateString,
          //   onChanged: provider.onLoanDurationChanged,
          // ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "Loan Type",
              hintText: "Select Loan Type",
              value: state.loanType,
              items: const [
                "Purchase Order",
                "Local Purchase Order",
                "Working Capital",
                "Inventory Financing",
                "Asset Financing",
                "Murabaha",
                "Musharakah",
              ],
              validator: Validator.instance.vaildateString,
              onChanged: provider.onLoanTypeChanged,
            ),
          ),

          AppTextFieldDropdown(
            label: "What do you need it for?",
            hintText: "Select Reason",
            value: state.reason,
            items: const [
              "Purchase Inventory",
              "Purchase Order",
              "Pay Suppliers",
              "General Working Capital",
              "Make a Supply",
              "Discount an Invoice",
              "Pay Salary",
              "Purchase Equipment",
              "Working Capital Financing",
              "Asset Financing",
              "Partnership",
              "Inventory Financing",
              "Other",
            ],
            validator: Validator.instance.vaildateString,
            onChanged: provider.onReasonChanged,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Note",
              hintText: "You can explain in a few words",
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.done,
              validator: Validator.instance.vaildateString,
              maxLines: 4,
              controller: provider.noteCtrl,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: AppElevatedButton(
              text: "Continue",
              shape: const StadiumBorder(),
              onPressed: provider.onContinue,
            ),
          ),
          const SizedBox(height: 60),
        ],
      ),
    );
  }
}
