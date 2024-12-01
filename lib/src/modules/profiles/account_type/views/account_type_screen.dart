import "package:flutter/material.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";

class AccountTypeScreen extends StatelessWidget {
  static const routeName = "/account_type";
  const AccountTypeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const ProfileSetupAppBar(
        index: 4,
        text: "Account Type",
        description: "Industry regulation requires us to collect this "
            "information to determine information needed",
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: AppTextFieldDropdown(
              label: "Account Type",
              items: const [
                "Personal",
                "Business",
              ],
              onChanged: (v) {},
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 64),
            child: AppElevatedButton(text: "Save & Continue"),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
