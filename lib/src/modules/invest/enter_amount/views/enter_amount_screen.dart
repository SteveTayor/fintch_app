import "package:flutter/material.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../payment_summary/views/payment_summary_screen.dart";

class EnterAmountScreen extends StatelessWidget {
  static const routeName = "/enter_amount";
  const EnterAmountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
      ),
      body: ListView(
        children: [
          Text(
            "Enter Amount",
            style: TextStyle(
              color: const Color(0xFF6E7191),
              fontWeight: FontWeight.bold,
              fontSize: context.textTheme.headlineSmall!.fontSize! - 3,
            ),
            textAlign: TextAlign.center,
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: AppTextField(
              hintText: "₦0.00",
              textAlign: TextAlign.center,
              style: context.textTheme.headlineSmall,
              keyboardType: TextInputType.number,
              hasBorder: false,
              autoFocus: true,
              onFieldSubmitted: (p0) =>
                  // validate it first
                  navigator.pushNamed(PaymentSummaryScreen.routeName),
            ),
          ),
          const Text(
            "Basic Limit: ₦20,000",
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
