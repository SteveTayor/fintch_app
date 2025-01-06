import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class HowDidYouHearDropdown extends ConsumerWidget {
  const HowDidYouHearDropdown({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.read(personalInfoProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: AppTextFieldDropdown(
        label: "How did you hear about TradeLenda",
        hintText: "Select",
        validator: Validator.instance.vaildateString,
        value: provider.howDidYouHear,
        items: const [
          "By referral",
          "From a friend",
          "Social media",
          "Community or influencers",
          "TradeLenda partner",
        ],
        onChanged: provider.onHowDidYouHearChanged,
      ),
    );
  }
}
