import "package:flutter/material.dart";
import "package:otp_pin_field/otp_pin_field.dart";

import "../../../configs/theme/app_colors.dart";

// @Deprecated("Use [PinTextField] instead")
class OldPinTextField extends StatelessWidget {
  // @Deprecated("Use [PinTextField] instead")
  const OldPinTextField({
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
