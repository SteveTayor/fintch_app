import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/phone_prefix_icon.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../reuseable/utils/phone_number_formatter.dart";
import "../../../../reuseable/utils/pop_scope_manager.dart";
import "../../../../reuseable/utils/validators/validator.dart";
import "../../account_type/views/components/profile_setup_page_indicator.dart";
import "../next_of_kin_info_provider.dart";

class NextOfKinInfoScreen extends ConsumerWidget {
  static const routeName = "/next_of_kin_info";
  const NextOfKinInfoScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(nextOfKinInfoProvider);
    final canPop = ref.watch(popScopeProvider);
    final onPop = ref.read(popScopeProvider.notifier).onPopInvokedWithResult;
    bool shouldUpdate = provider.shouldUpdate;

    return InactivityWrapper(
      child: AppScaffold(
        canPop: shouldUpdate || canPop,
        onPopInvokedWithResult: shouldUpdate ? null : onPop,
        appBar: ProfileSetupAppBar(
          leading: shouldUpdate
              ? const AppBarBackButton(alignment: Alignment.topLeft)
              : const SizedBox.shrink(),
          index: 3,
          extraWidget: const ProfileSetupPageIndicator(3),
          text: "Next of Kin Info",
          description: "Tell us who to call in case of emergencies",
        ),
        body: Form(
          key: provider.formKey,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              AppTextField(
                label: "First name",
                hintText: "Input his/her first name",
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                validator: Validator.instance.vaildateName,
                controller: provider.firstNameCtrl,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: AppTextField(
                  label: "Last name",
                  hintText: "Input his/her last name",
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  validator: Validator.instance.vaildateName,
                  controller: provider.lastNameCtrl,
                ),
              ),
              AppTextFieldDropdown(
                label: "Gender",
                hintText: "Select his/her gender",
                value: provider.gender,
                items: const ["Male", "Female"],
                validator: Validator.instance.vaildateString,
                onChanged: provider.onGenderChanged,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: AppTextFieldDropdown(
                  label: "Next of kin's Relationship",
                  hintText: "How do you know them",
                  items: const [
                    "Friends",
                    "Brother",
                    "Sister",
                    "Father",
                    "Mother",
                    "Spouse",
                    "Relative",
                  ],
                  validator: Validator.instance.vaildateString,
                  onChanged: provider.onRelationshipChanged,
                ),
              ),
              AppTextField(
                label: "Email",
                hintText: "Enter his/her email",
                keyboardType: TextInputType.emailAddress,
                textCapitalization: TextCapitalization.sentences,
                textInputAction: TextInputAction.next,
                validator: Validator.instance.validateEmail,
                controller: provider.emailCtrl,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: AppTextField(
                  label: "Phone Number",
                  hintText: "Enter his/her phone number",
                  prefixIcon: const PhonePrefixIcon(),
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  inputFormatters: [PhoneNumberInputFormatter()],
                  validator: Validator.instance.validateNigerianPhoneNumber,
                  controller: provider.phoneCtrl,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: AppTextField(
                  label: "Address",
                  hintText: "Input his/her address",
                  keyboardType: TextInputType.streetAddress,
                  textCapitalization: TextCapitalization.sentences,
                  textInputAction: TextInputAction.next,
                  validator: Validator.instance.vaildateAddress,
                  controller: provider.addressCtrl,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(top: 24),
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
