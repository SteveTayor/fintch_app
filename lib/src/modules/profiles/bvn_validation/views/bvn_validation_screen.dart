import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../reuseable/utils/validators/validator.dart";
import "../../account_type/views/components/profile_setup_page_indicator.dart";
import "../providers/bvn_validation_provider.dart";

class BvnValidationScreen extends ConsumerWidget {
  static const routeName = "/bvn_validation";
  const BvnValidationScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(bvnValidationProvider);
    // ref.refresh(personalInfoProvider);

    return InactivityWrapper(
      child: AppScaffold(
        onPopInvokedWithResult: (p0, p1) => provider.clear(),
        appBar: ProfileSetupAppBar(
          onBackPressed: () {
            provider.clear();
            navigator.pop();
          },
          index: 0,
          extraWidget: const ProfileSetupPageIndicator(0),
          text: "BVN Validation",
          description: "Industry regulation requires us to collect this "
              "information to verify your identity.",
        ),
        body: Form(
          key: provider.formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("BVN (Bank Verification Number)"),
                    Text("*", style: TextStyle(color: Colors.red)),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: AppTextField(
                    // label: "",
                    // hintText: "Enter your BVN",
                    onChanged: provider.onChanged,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.next,
                    inputFormatters: [NumberInputFormatter()],
                    validator: Validator.instance.validateBvn,
                    controller: provider.bvnCtrl,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 64),
                  child: AppElevatedButton(
                    text: "Validate",
                    onPressed: provider.onValidate,
                  ),
                ),
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
