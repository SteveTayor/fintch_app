import "package:flutter/material.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";

class ReferralCodeTextField extends StatelessWidget {
  const ReferralCodeTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: AppTextField(
        label: "Referral code",
        hintText: "Input your referral's code",
      ),
    );
  }
}
