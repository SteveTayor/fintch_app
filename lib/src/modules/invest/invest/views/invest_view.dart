import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../model/investment_item_model.dart";
import "../provider/investment_provider.dart";
import "components/invest_view_balance_cards.dart";
import "components/investment_listcards.dart";

// class InvestView extends StatefulWidget {
//   const InvestView({super.key});

//   @override
//   State<InvestView> createState() => _InvestViewState();
// }

// class _InvestViewState extends State<InvestView>
//     with SingleTickerProviderStateMixin {
//   late TabController controller;

//   @override
//   void initState() {
//     controller = TabController(length: 2, vsync: this);
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: PreferredSize(
//         preferredSize: const Size.fromHeight(300),
//         child: Column(
//           children: [
//             const InvestViewBalanceCards(),
//             const SizedBox(height: 10),
//             TabBar(
//               controller: controller,
//               tabs: const [
//                 Tab(text: "Lenda Investment"),
//                 Tab(text: "ARM Investment"),
//               ],
//             ),
//           ],
//         ),
//       ),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.only(bottom: 56),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               AppSvgImage(
//                 AppAssets.loanViewEmptyState,
//                 width: 200,
//                 height: 200,
//               ),
//               Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Text(
//                   "Start lending in verified opportunities",
//                   textAlign: TextAlign.center,
//                   style: context.textTheme.headlineSmall,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class InvestView extends ConsumerStatefulWidget {
  const InvestView({super.key});

  @override
  ConsumerState<InvestView> createState() => _InvestViewState();
}

class _InvestViewState extends ConsumerState<InvestView>
    with SingleTickerProviderStateMixin {
  late TabController controller;

  @override
  void initState() {
    controller = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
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
      body: TabBarView(
        controller: controller,
        children: [
          // Lenda Investment Tab
          _buildLendaInvestmentTab(),
          // ARM Investment Tab
          _buildArmInvestmentTab(),
        ],
      ),
    );
  }

  Widget _buildLendaInvestmentTab() {
    // Replace this with your actual provider for Lenda investments
    final investmentState = ref.watch(lendaInvestmentProvider);

    return AppFutureBuilder(
      state: investmentState,
      loading: const Center(
        child: CircularProgressIndicator(),
      ),
      empty: _buildEmptyState(),
      onData: (investments) => _buildInvestmentList(investments),
      onRefreshOrTryAgain: () {
        // Refresh logic
        ref.refresh(lendaInvestmentProvider);
      },
    );
  }

  Widget _buildArmInvestmentTab() {
    // For now, showing empty state for ARM investments
    return _buildEmptyState();
  }

  Widget _buildEmptyState() {
    return Center(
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
    );
  }

  Widget _buildInvestmentList(List<InvestmentOpportunity> investments) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: investments.length,
      itemBuilder: (context, index) {
        final investment = investments[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InvestmentOpportunityCard(
            investment: investment,
            onTap: () {
              // Navigate to investment details
            },
          ),
        );
      },
    );
  }
}
