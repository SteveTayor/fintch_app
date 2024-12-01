import "package:flutter/material.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";

class BvnValidationScreen extends StatelessWidget {
  static const routeName = "/bvn_validation";
  const BvnValidationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const ProfileSetupAppBar(
        index: 2,
        text: "BVN Validation",
        description: "Industry regulation requires us to collect this "
            "information to verify your identity.",
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: const [
          Padding(
            padding: EdgeInsets.only(top: 8),
            child: AppTextField(
              label: "BVN (Bank Verification Number)",
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 64),
            child: AppElevatedButton(text: "Validate"),
          ),
          SizedBox(height: 50),
        ],
      ),
    );
  }
}
