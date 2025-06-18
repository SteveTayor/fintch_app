import "package:flutter/material.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "components/invest_view_balance_cards.dart";

class InvestView extends StatefulWidget {
  const InvestView({super.key});

  @override
  State<InvestView> createState() => _InvestViewState();
}

class _InvestViewState extends State<InvestView>
    with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    controller = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(300),
        child: Column(
          children: [
            const InvestViewBalanceCards(),
            const SizedBox(height: 10),
            TabBar(
              controller: controller,
              tabs: const [
                Tab(text: "Lenda Investment"),
                Tab(text: "ARM Investment"),
              ],
            ),
          ],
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
                  "Start lending in verified opportunities",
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
