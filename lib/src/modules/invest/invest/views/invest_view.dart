import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../services/api/models/investment/get_all_lenda_investment_response.dart";
import "../../../../services/api/models/investment/get_single_investment_response.dart";
import "../../investment_screen/investment_screen.dart";
import "../model/investment_item_model.dart";
import "../provider/batched_investment_provider.dart";
import "../provider/investment_provider.dart";
import "components/invest_view_balance_cards.dart";
import "components/investment_listcards.dart";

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
        preferredSize: const Size.fromHeight(290),
        child: Column(
          children: [
            const SizedBox(height: 10),
            const InvestViewBalanceCards(),
            const SizedBox(height: 10),
            Flexible(
              flex: 1,
              child: TabBar(
                controller: controller,
                tabs: const [
                  Tab(text: "Lenda Investment"),
                  Tab(text: "ARM Investment"),
                ],
              ),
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
    // final investmentState = ref.watch(lendaInvestmentRawProvider);
    final batchedState = ref.watch(batchedLendaInvestmentProvider);

    return AppFutureBuilder(
      // state: investmentState,
      state: batchedState,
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
    return _buildArmEmptyState();
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 0),
        child: SingleChildScrollView(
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
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildArmEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 0),
        child: SingleChildScrollView(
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
                  "Lend to the supply chain and earn more",
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineSmall,
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInvestmentList(
    List<InvestmentOpportunity?> investments,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        await ref.refresh(lendaInvestmentRawProvider.future);
        ref.invalidate(batchedLendaInvestmentProvider);
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: investments.length,
        itemBuilder: (context, index) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref
                .read(batchedLendaInvestmentProvider.notifier)
                .loadMoreIfNeeded(index);
          });

          final investmentResponse = investments[index];
          // final investmentResponse = investments[index];
          // final investment = InvestmentOpportunity(
          //   id: investmentResponse?.id ?? "",
          //   title: investmentResponse?.investmentType ?? "",
          //   amount:
          //       '₦${investmentResponse?.investmentAmount?.toStringAsFixed(2) ?? '0.00'}',
          //   time: investmentResponse?.createdAt?.toIso8601String() ?? "",
          //   type: investmentResponse?.investmentType ?? "Trade Lenda",
          //   status: investmentResponse?.investmentStatus ?? '',
          // );
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InvestmentOpportunityCard(
              investment: investmentResponse!,
              onTap: () {
                // Map or convert investmentResponse to GetSingleInvestmentResponse if needed
                final fullList =
                    ref.read(lendaInvestmentRawProvider).valueOrNull ?? [];
                final selected = fullList.firstWhere(
                  (e) => e.id == investmentResponse.id,
                );

                ref
                    .read(selectedInvestmentProvider.notifier)
                    .state = selected !=
                        null
                    ? GetSingleInvestmentResponse.fromJson(selected.toJson())
                    : null;

                // ref.read(selectedInvestmentProvider.notifier).state =
                //     investmentResponse != null
                //         ? GetSingleInvestmentResponse.fromJson(
                //             investmentResponse.toJson(),
                //           )
                //         : null;
                Navigator.pushNamed(context, InvestmentDetailsScreen.routeName);
              },
            ),
          );
        },
      ),
    );
  }
}
