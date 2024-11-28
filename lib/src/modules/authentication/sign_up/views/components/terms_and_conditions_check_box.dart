import "package:flutter/gestures.dart";
import "package:flutter/material.dart";

import "../../../../../reuseable/utils/show_text.dart";

class TermsAndConditionsCheckBox extends StatelessWidget {
  const TermsAndConditionsCheckBox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 16, 16),
      child: Row(
        children: [
          Checkbox(
            value: false,
            side: const BorderSide(color: Color(0xFFADB5BD)),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
            onChanged: (v) {},
          ),
          Flexible(
            child: Text.rich(
              TextSpan(
                children: [
                  const TextSpan(text: "I agree with the "),
                  TextSpan(
                    text: "Terms and Conditions ",
                    style: const TextStyle(color: Color(0xFF054B99)),
                    recognizer: TapGestureRecognizer()
                      ..onTap = () => showText("Opens the T&Cs"),
                  ),
                  const TextSpan(text: "of Trade Lenda"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
