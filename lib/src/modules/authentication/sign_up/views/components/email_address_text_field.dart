import "package:flutter/material.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";

class EmailAddressTextField extends StatelessWidget {
  const EmailAddressTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: AppTextField(label: "Email address"),
    );
  }
}
