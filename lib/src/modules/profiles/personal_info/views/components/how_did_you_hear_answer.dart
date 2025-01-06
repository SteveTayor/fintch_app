import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../providers/personal_info_provider.dart";

class HowDidYouHearAnswer extends ConsumerWidget {
  const HowDidYouHearAnswer({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(personalInfoProvider);

    if (provider.howDidYouHear == null ||
        provider.howDidYouHear == "From a friend") {
      return const SizedBox.shrink();
    }

    return AnimatedOpacity(
      duration: Durations.long4,
      opacity: provider.answerOpacity,
      child: AppTextField(
        label: switch (provider.howDidYouHear) {
          "By referral" => "Referral code",
          "Social media" => "Social Media",
          "Community or influencers" => "Community or Influencers",
          "TradeLenda partner" => "Tradelenda Partner",
          _ => "",
        },
        hintText: switch (provider.howDidYouHear) {
          "By referral" => "Enter the referral's code",
          "Social media" => "Which social media?",
          "Community or influencers" => "Please specify",
          "TradeLenda partner" => "Which of our partners?",
          _ => "",
        },
        keyboardType: TextInputType.number,
        textInputAction: TextInputAction.next,
        // validator: Validator.instance.validateNumber,
        controller: provider.answerCtrl,
      ),
    );
  }
}
