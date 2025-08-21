import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/phone_prefix_icon.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../reuseable/utils/validators/validator.dart";
import "../providers/add_guarantor_provider.dart";

class AddGuarantorsScreen extends ConsumerWidget {
  static const routeName = "/add_guarantors";
  const AddGuarantorsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(addGuarantorProvider);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("Add Guarantor"),
        ),
        body: Form(
          key: provider.formKey,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              AppTextFieldDropdown(
                label: "Title",
                hintText: "Select his/her title",
                value: provider.title,
                items: const ["Mr", "Mrs", "Miss"],
                onChanged: provider.onTitleChanged,
                validator: Validator.instance.vaildateString,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: AppTextField(
                  label: "First Name",
                  hintText: "Enter his/her first name",
                  keyboardType: TextInputType.name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  validator: Validator.instance.vaildateName,
                  controller: provider.firstNameCtrl,
                ),
              ),
              AppTextField(
                label: "Last Name",
                hintText: "Enter his/her last name",
                keyboardType: TextInputType.name,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                validator: Validator.instance.vaildateName,
                controller: provider.lastNameCtrl,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: AppTextField(
                  label: "Email",
                  hintText: "e.g guarantor@example.com",
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  validator: Validator.instance.validateEmail,
                  controller: provider.emailCtrl,
                ),
              ),
              AppTextField(
                label: "Mobile Number",
                hintText: "08012345678",
                prefixIcon: const PhonePrefixIcon(),
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.next,
                inputFormatters: [NumberInputFormatter()],
                validator: Validator.instance.validateNigerianPhoneNumber,
                controller: provider.phoneCtrl,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 44),
                child: AppElevatedButton(
                  text: "Save",
                  onPressed: provider.onSave,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
