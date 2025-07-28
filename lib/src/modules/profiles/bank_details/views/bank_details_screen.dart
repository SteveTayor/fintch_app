import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../reuseable/utils/validators/validator.dart";
import "../../../home/transfer_funds/views/components/account_name_loading_indicator.dart";
import "../provider/bank_details_provider.dart";

class BankDetailsScreen extends ConsumerWidget {
  static const routeName = "/bank_details";
  const BankDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(bankDetailsProvider);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: const ProfileSetupAppBar(
          index: 1,
          text: "Bank Details",
          description: "Which bank should we disburse loans to?",
        ),
        body: Form(
          key: provider.formKey,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              AppTextFieldDropdown(
                label: "Bank Name",
                hintText: "Select Bank",
                value: provider.bankName,
                items: provider.bankList,
                onChanged: provider.onBankNameChanged,
                validator: Validator.instance.vaildateString,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: AppTextField(
                  label: "Account Name",
                  hintText: "Auto generated Account Name",
                  // hintText: "Enter the name on the account",
                  keyboardType: TextInputType.name,
                  readOnly: true,
                  textCapitalization: TextCapitalization.sentences,
                  suffixIcon:
                      AccountNameLoadingIndicator(provider.loadingAccountName),
                  textInputAction: TextInputAction.next,
                  validator: Validator.instance.vaildateString,
                  controller: provider.bankAccounNameCtrl,
                ),
              ),
              AppTextField(
                label: "Account Number",
                hintText: "Enter the account number",
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                validator: Validator.instance.validateAccountNumber,
                controller: provider.bankAccounNumberCtrl,
                onChanged: provider.onAccountNumberChanged,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: AppTextFieldDropdown(
                  label: "Did you take a loan in the last 12 months?",
                  hintText: "Select answer",
                  value: provider.wasLoanTakenBefore,
                  items: const ["Yes", "No"],
                  onChanged: provider.onTookLoanBeforeChanged,
                  validator: Validator.instance.vaildateString,
                ),
              ),
              if (provider.wasLoanTakenBefore == "Yes")
                AppTextField(
                  label: "How much was the loan",
                  hintText: "Enter the loan amount",
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  validator: Validator.instance.validateNumber,
                  controller: provider.loanAmountCtrl,
                ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: provider.wasLoanTakenBefore == "Yes" ? 16 : 0,
                ),
                child: AppTextFieldDropdown(
                  label: "Does this bank support online banking?",
                  hintText: "Selct answer",
                  value: provider.hasOnlineBanking,
                  items: const ["Yes", "No"],
                  onChanged: provider.onHasOnlineBankingChanged,
                  validator: Validator.instance.vaildateString,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: provider.wasLoanTakenBefore == "Yes" ? 0 : 16,
                ),
                child: AppTextField(
                  label: "Email",
                  hintText: "Enter your email address",
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  validator: Validator.instance.validateEmail,
                  controller: provider.emailCtrl,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 32),
                child: AppElevatedButton(
                  text: "Save & Continue",
                  onPressed: provider.onSaveAndContinue,
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }
}
