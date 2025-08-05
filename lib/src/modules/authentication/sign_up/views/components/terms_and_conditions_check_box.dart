import "package:flutter/gestures.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/utils/show_text.dart";
import "../../../../terms_and_condition/views/terms_and_conditions_screen.dart";
import "../../providers/sign_up_provider.dart";

class TermsAndConditionsCheckBox extends ConsumerWidget {
  const TermsAndConditionsCheckBox({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final provider = ref.watch(signUpProvider);

    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 16, 8),
      child: Row(
        children: [
          Checkbox(
            value: provider.hasReadTAndC,
            side: const BorderSide(color: Color(0xFFADB5BD)),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(6)),
            ),
            onChanged: provider.onTAndCChanged,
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
                      ..onTap = () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const TermsAndConditionsScreen()),
                        );
                        // showText("Opens the T&Cs");
                      },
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
