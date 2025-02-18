import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/bottom_nav_for_buttons.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../providers/add_documents_provider.dart";

class AddDocumentsScreen extends ConsumerWidget {
  static const routeName = "/add_documents";
  const AddDocumentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(addDocumentsProvider);
    
    return AppScaffold(
      appBar: const ProfileSetupAppBar(
        index: 0,
        text: "Add Documents",
        description: "Upload your documents for easy verification",
      ),
      bottomNavigationBar: BottomNavForButtons(
        child: AppElevatedButton(
          text: "Next",
          onPressed: () {},
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: PageView(
          children: [
            Column(
              children: [
                AppTextFieldDropdown(
                  label: "What type of ID Card do you have?",
                  hintText: "Select",
                  // value: ,
                  items: const [
                    "National ID",
                    "International Passport",
                    "Drivers License",
                    "Voters Card",
                  ],
                  onChanged: (v) {},
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
