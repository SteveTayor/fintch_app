import "package:flutter/material.dart";
import "package:otp_pin_field/otp_pin_field.dart";

import "../../../configs/theme/app_colors.dart";

class PinTextField extends StatelessWidget {
  const PinTextField({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return OtpPinField(
      otpPinFieldDecoration: OtpPinFieldDecoration.defaultPinBoxDecoration,
      autoFocus: false,
      otpPinFieldStyle: const OtpPinFieldStyle(
        activeFieldBorderColor: AppColors.blue,
        // fieldBorderRadius: 20,
        fieldBorderWidth: 1,
        fieldPadding: 20,
      ),
      onSubmit: (val) {},
      onChange: (val) {},
    );
  }
}
