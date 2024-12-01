import "package:flutter/material.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/profile_setup_app_bar.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";

class BusinessDetailsScreen extends StatelessWidget {
  static const routeName = "/business_details";
  const BusinessDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: const ProfileSetupAppBar(
        index: 3,
        text: "Business Details",
        description:
            "Industry regulation requires us to collect this information to "
            "verify your identity.",
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const AppTextField(
            label: "Business Name",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "Business category",
              items: const ["Technology", "Finance", "Medical", "Others"],
              onChanged: (v) {},
            ),
          ),
          Card(
            color: AppColors.white,
            elevation: .8,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFFCED4DA),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    Checkbox(value: false, onChanged: (v) {}),
                    const Flexible(
                      child: Text(
                        "Your business address is the same as your "
                        "residential address",
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "Business  Trading Address",
            ),
          ),
          AppTextFieldDropdown(
            label: "Country",
            items: const [
              "Nigeria",
              "Canada",
              "United States",
              "United Kingdom",
            ],
            onChanged: (v) {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "State",
              items: const [
                "Nigeria",
                "Canada",
                "United States",
                "United Kingdom",
              ],
              onChanged: (v) {},
            ),
          ),
          AppTextFieldDropdown(
            label: "L.G.A",
            items: const [
              "Nigeria",
              "Canada",
              "United States",
              "United Kingdom",
            ],
            onChanged: (v) {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "Annual Income",
              items: const [
                "100,000",
                "400,000",
                "5,000,000",
              ],
              onChanged: (v) {},
            ),
          ),
          Card(
            color: AppColors.white,
            elevation: .8,
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFFCED4DA),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Flexible(
                      child: Text(
                        "Do you plan to use this business account outside of "
                        "the stated business subcategory",
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio(value: 1, groupValue: 0, onChanged: (v) {}),
                            const Text("Yes"),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Radio(value: 2, groupValue: 2, onChanged: (v) {}),
                            const Text("No"),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Card(
              color: AppColors.white,
              elevation: .8,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFCED4DA),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Flexible(
                        child: Text(
                          "Do you have other source of funds?",
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Radio(value: 1, groupValue: 1, onChanged: (v) {}),
                              const Text("Yes"),
                            ],
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Radio(value: 2, groupValue: 1, onChanged: (v) {}),
                              const Text("No"),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          AppTextFieldDropdown(
            label: "Number of outlet",
            items: const [
              "1",
              "2",
              "A Lot",
            ],
            onChanged: (v) {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "How do you sell?",
              items: const [
                "Online",
                "Offline",
                "Both",
              ],
              onChanged: (v) {},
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
