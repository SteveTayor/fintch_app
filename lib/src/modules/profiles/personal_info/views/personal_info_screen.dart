import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../reuseable/utils/extensions/context.dart";
import "components/profile_setup_page_indicator.dart";

class PersonalInfoScreen extends StatelessWidget {
  static const routeName = "/personal_info";
  const PersonalInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: const AppBarBackButton(),
        toolbarHeight: 130,
        centerTitle: true,
        title: Padding(
          padding: const EdgeInsets.only(right: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              AppSvgImage(
                AppAssets.logo,
                width: 40,
                height: 40,
              ),
              const ProfileSetupPageIndicator(),
              Padding(
                padding: const EdgeInsets.only(top: 4, bottom: 2),
                child: Text(
                  "Personal Info".toUpperCase(),
                  textAlign: TextAlign.center,
                  style: context.textTheme.bodyLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                "Tell us more about you",
                textAlign: TextAlign.center,
                style: context.textTheme.bodySmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const AppTextField(
            label: "Date of birth",
            readOnly: true,
            suffixIcon: Icon(Icons.calendar_month_outlined),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "Gender",
              items: const ["Male", "Female"],
              onChanged: (v) {},
            ),
          ),
          AppTextFieldDropdown(
            label: "Marital Status",
            items: const ["Single", "Married"],
            onChanged: (v) {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "Educational Level",
              items: const [
                "Primary School",
                "Secondary School",
                "Undergradute",
                "Graduate",
                "Masters",
                "PhD",
              ],
              onChanged: (v) {},
            ),
          ),
          AppTextFieldDropdown(
            label: "Identification type",
            items: const [
              "NIN",
              "BVN",
              "International Passport",
              "Permanent Voter's Card",
              "Driver's License",
              "National ID Card",
            ],
            onChanged: (v) {},
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: AppTextField(
              label: "ID number",
            ),
          ),
          const AppTextField(
            label: "Address",
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: AppTextFieldDropdown(
              label: "Country",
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
            label: "State",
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
              label: "L.G.A",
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
            label: "Residential Status",
            items: const [
              "Land Lord",
              "Tenant",
              "Sqauter",
              "Floater",
            ],
            onChanged: (v) {},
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
