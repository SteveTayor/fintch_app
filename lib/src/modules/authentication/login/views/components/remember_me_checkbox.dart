import "package:flutter/material.dart";

import "../../../../../configs/route_config.dart";
import "../../../forgot_password/views/forgot_password_screen.dart";

class RememberMeCheckbox extends StatelessWidget {
  const RememberMeCheckbox({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(value: false, onChanged: (v) {}),
              const Text("Remember me"),
            ],
          ),
          TextButton(
            onPressed: () =>
                navigator.pushNamed(ForgotPasswordScreen.routeName),
            child: const Text("Forgot Pssword"),
          ),
        ],
      ),
    );
  }
}
