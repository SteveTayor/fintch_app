import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../providers/account_type_provider.dart";
import "components/profile_setup_page_indicator.dart";

class AccountTypeScreen extends ConsumerWidget {
  static const routeName = "/account_type";
  const AccountTypeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(accountTypeProvider);

    return InactivityWrapper(
      child: AppScaffold(
        onPopInvokedWithResult: (_, __) => provider.clear(),
        appBar: ProfileSetupAppBar(
          index: 2,
          extraWidget: const ProfileSetupPageIndicator(2),
          onBackPressed: () {
            provider.clear();
            navigator.pop();
          },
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
                onChanged: provider.onAccountTypeChanged,
                value: provider.accountType,
                label: "Account Type",
                hintText: "Select Account Type",
                items: const [
                  "Personal",
                  "Business",
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 64),
              child: AppElevatedButton(
                text: "Save & Continue",
                onPressed: provider.onSaveAndContinue,
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}
