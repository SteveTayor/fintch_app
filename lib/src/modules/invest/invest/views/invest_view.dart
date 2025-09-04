import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../services/api/models/investment/get_all_lenda_investment_response.dart";
import "../../../../services/api/models/investment/get_single_investment_response.dart";
import "../../../../services/inactivity/inactivity_service.dart";
import "../../investment_screen/investment_screen.dart";
import "../../investment_screen/provider/investment_details_provider.dart";
import "../model/investment_item_model.dart";
import "../provider/batched_investment_provider.dart";
import "../provider/investment_provider.dart";
import "components/invest_view_balance_cards.dart";
import "components/investment_card_shimmer.dart";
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
    InactivityService.instance.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final investState = ref.watch(batchedLendaInvestmentProvider);
    return InactivityWrapper(
      child: Scaffold(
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
            _buildLendaInvestmentTab(investState),
            // ARM Investment Tab
            _buildArmInvestmentTab(),
          ],
        ),
      ),
    );
  }

  // Widget _buildLendaInvestmentTab() {
  // Replace this with your actual provider for Lenda investments
  // final investmentState = ref.watch(lendaInvestmentRawProvider);
  // final batchedState = ref.watch(batchedLendaInvestmentProvider);
  Widget _buildLendaInvestmentTab(
      AsyncValue<List<InvestmentOpportunity>> state) {
    return AppFutureBuilder<List<InvestmentOpportunity>>(
      // return AppFutureBuilder(
      // state: investmentState,
      state: state,
      loading: const InvestmentListShimmer(),
      empty: _buildEmptyState(
        "Start lending in verified opportunities",
      ),
      onError: (error, stackTrace) {
        Future.delayed(const Duration(seconds: 6), () {
          // only retry if still error
          final latest = ref.read(globalProvider).investmentBalance;
          if (latest.hasError) {
            ref
                .read(batchedLendaInvestmentProvider.notifier)
                .refreshBatchedInvestments();
          }
        });
        return const InvestmentListShimmer();
      },

      onData: (investments) => _buildInvestmentList(investments),
      onRefreshOrTryAgain: () async {
        // Refresh logic
        // Refresh the batched list by refetching raw data
        await ref
            .read(batchedLendaInvestmentProvider.notifier)
            .refreshBatchedInvestments();
      },
    );
  }

  Widget _buildArmInvestmentTab() => _buildEmptyState(
        "Lend to the supply chain and earn more",
      );

  Widget _buildEmptyState(String message) {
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
                  message,
                  textAlign: TextAlign.center,
                  style: context.textTheme.headlineSmall,
                ),
              ),
              const SizedBox(height: 30),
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
        await ref
            .read(batchedLendaInvestmentProvider.notifier)
            .refreshBatchedInvestments();
      },
      child: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: investments.length,
        itemBuilder: (context, index) {
          if (index >= investments.length - 1) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              final notifier =
                  ref.read(batchedLendaInvestmentProvider.notifier);
              if (notifier.canLoadMore) notifier.loadMoreIfNeeded(index);
            });
          }
          final inv = investments[index];
          // WidgetsBinding.instance.addPostFrameCallback((_) {
          //   ref
          //       .read(batchedLendaInvestmentProvider.notifier)
          //       .loadMoreIfNeeded(index);
          // });

          // final investmentResponse = investments[index];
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
              // investment: investmentResponse!,
              investment: inv!,
              onTap: () async {
                // Map or convert investmentResponse to GetSingleInvestmentResponse if needed
                final fullList =
                    ref.read(lendaInvestmentRawProvider).valueOrNull ?? [];
                final selected = fullList.firstWhere(
                  (e) => e.id == inv.id,
                );
                // final full = inv.rawData;

                // Convert the  "all‑lenda" response back into the single‑investment response:
                // final single =
                //     GetSingleInvestmentResponse.fromJson(full.toJson());

                // ref
                //     .read(selectedInvestmentProvider.notifier)
                //     .state = selected !=
                //         null
                //     ? GetSingleInvestmentResponse.fromJson(selected.toJson())
                //     : null;

                // ref.read(selectedInvestmentProvider.notifier).state =
                //     investmentResponse != null
                //         ? GetSingleInvestmentResponse.fromJson(
                //             investmentResponse.toJson(),
                //           )
                //         : null;
                // Navigator.pushNamed(context, InvestmentDetailsScreen.routeName);
                // ref.read(selectedInvestmentProvider.notifier).state = null;
                if (selected != null) {
                  ref.read(selectedInvestmentProvider.notifier).state =
                      GetSingleInvestmentResponse.fromJson(selected.toJson());
                  unawaited(Navigator.pushNamed(
                      context, InvestmentDetailsScreen.routeName));
                }
                // final notifier =
                //     ref.read(investmentDetailsScreenProvider.notifier);

                // final success = await notifier.fetchInvestment(single.id);
                // if (context.mounted && success) {
                //   ref.read(selectedInvestmentProvider.notifier).state = single;
                //   Navigator.pushNamed(
                //       context, InvestmentDetailsScreen.routeName);
                // }
              },
            ),
          );
        },
      ),
    );
  }
}
