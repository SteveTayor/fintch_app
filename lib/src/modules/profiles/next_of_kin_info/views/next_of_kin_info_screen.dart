import "package:flutter/material.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/phone_prefix_icon.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";

class NextOfKinInfoScreen extends StatelessWidget {
  static const routeName = "/next_of_kin_info";
  const NextOfKinInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const ProfileSetupAppBar(
        index: 1,
        text: "next of kin Info",
        description: "Tell us who to call in case of emergencies",
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const AppTextField(
            label: "First name",
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Last name",
            ),
          ),
          AppTextFieldDropdown(
            label: "Gender",
            items: const ["Male", "Female"],
            onChanged: (v) {},
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Next of kin's Relationship",
            ),
          ),
          const AppTextField(
            label: "Email",
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Mobile number",
              prefixIcon: PhonePrefixIcon(),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(bottom: 16),
            child: AppTextField(
              label: "Address",
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 24),
            child: AppElevatedButton(text: "Save & Continue"),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
