import "package:flutter/material.dart";

import "../../../../../reuseable/components/text_fields/app_text_field.dart";

class FirstNameTextField extends StatelessWidget {
  const FirstNameTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(16, 32, 16, 16),
      child: AppTextField(label: "First Name"),
    );
  }
}
