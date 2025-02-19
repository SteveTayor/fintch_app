import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "components/get_loan_button.dart";
import "components/loan_status_cards.dart";
import "components/loan_view_tab_bar.dart";

class LoanView extends StatefulWidget {
  const LoanView({
    super.key,
  });

  @override
  State<LoanView> createState() => _LoanViewState();
}

class _LoanViewState extends State<LoanView>
    with SingleTickerProviderStateMixin {
  late TabController controller;
  @override
  void initState() {
    controller = TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(350),
        child: Padding(
          padding: const EdgeInsets.only(top: 70),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // const LoanAndGuarantorChips(),
              const LoanStatusCards(),
              const GetLoanButton(),
              LoanViewTabBar(controller: controller),
            ],
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(bottom: 56),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AppSvgImage(
                AppAssets.loanViewEmptyState,
                width: 200,
                height: 200,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  "Get a loan to boost your business",
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineSmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
