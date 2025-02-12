import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../services/api/models/transfer/transfer_request.dart";
import "../../../invest/payment_summary/views/components/summary_key_value.dart";

class TransactionReceiptScreen extends StatelessWidget {
  static const routeName = "/transaction";
  const TransactionReceiptScreen({required this.transferRequest, super.key});

  final TransferRequest transferRequest;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        centerTitle: true,
        title: const Text(
          "Transaction",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(10),
          child: Divider(),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: IconButton(
              onPressed: () {},
              icon: AppSvgImage(
                AppAssets.supportIcon,
                color: AppColors.black,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFD9DBE9)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      "+₦50.000.00",
                      style: context.textTheme.headlineMedium?.copyWith(
                        color: const Color(0xFF054B99),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "Successful",
                      style: context.textTheme.bodySmall,
                    ),
                    SummaryKeyValue(
                      "Amount",
                      "₦50,000.00",
                      fontSize: context.textTheme.bodySmall?.fontSize,
                    ),
                    SummaryKeyValue(
                      "Fee",
                      "₦0.00",
                      fontSize: context.textTheme.bodySmall?.fontSize,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 8),
            child: SummaryKeyValue(
              "Transaction Type",
              "NIP",
              keyColor: Color(0xFF6E7191),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: SummaryKeyValue(
              "Beneficiary Name",
              "Oluwaykayode  Moses",
              keyColor: Color(0xFF6E7191),
            ),
          ),
          const SummaryKeyValue(
            "Beneficiary Bank",
            "GTBank Plc",
            keyColor: Color(0xFF6E7191),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: SummaryKeyValue(
              "Beneficiary Account",
              "******* 2441",
              keyColor: Color(0xFF6E7191),
            ),
          ),
          const SummaryKeyValue(
            "Remark",
            "Payment remark",
            keyColor: Color(0xFF6E7191),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: SummaryKeyValue(
              "Transaction Date",
              "2024-03-8:12:1 PM",
              keyColor: Color(0xFF6E7191),
            ),
          ),
          const Row(
            children: [
              Expanded(
                child: SummaryKeyValue(
                  "Transaction Number",
                  "3284jju495004i-4689ffi9-847999388",
                  keyColor: Color(0xFF6E7191),
                ),
              ),
              Icon(
                Icons.copy,
                size: 15,
                color: Color(0xFF054B99),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: DecoratedBox(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFD9DBE9)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: 8),
                      child: Text(
                        "More Actions",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            shape: const StadiumBorder(),
                          ),
                          label: const Text("Share Receipt"),
                          icon: Transform.flip(
                            flipX: true,
                            child: const Icon(Icons.reply_rounded),
                          ),
                        ),
                        OutlinedButton.icon(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            shape: const StadiumBorder(),
                          ),
                          icon: const Icon(
                            Icons.warning_rounded,
                            color: Color(0xFFED2E39),
                          ),
                          label: const Text("Report an issue"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}
