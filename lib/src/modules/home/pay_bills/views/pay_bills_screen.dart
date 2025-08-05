// views/pay_bills_screen.dart

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../services/inactivity/inactivity_service.dart";
import "../../../authentication/biometrci/provider/biometric_service.dart";
import "../provider/paybills_provider.dart";
import "../state/bill_model.dart";
import "../state/paybills_state.dart";
import "components/billing_overview_screen.dart";
import "components/billprovider_card.dart";

class PayBillsScreen extends ConsumerStatefulWidget {
  static const routeName = "/pay_bills";
  final BillType? initialType;
  const PayBillsScreen({super.key, this.initialType});

  @override
  ConsumerState<PayBillsScreen> createState() => _PayBillsScreenState();
}

class _PayBillsScreenState extends ConsumerState<PayBillsScreen> {
  @override
  void initState() {
    super.initState();
    final notifier = ref.read(payBillsNotifierProvider.notifier);
    final initial = widget.initialType;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (initial != null) {
        notifier.expandSection(initial);
      } else {
        // Expand all by default
        for (final type in BillType.values) {
          notifier.expandSection(type);
        }
      }
      ref.read(biometricServiceProvider).stopAuthentication();
    });
  }

  @override
  void dispose() {
    // Clean up inactivity service when app is disposed
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(payBillsNotifierProvider);
    final notifier = ref.read(payBillsNotifierProvider.notifier);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("PAY BILLS"),
          centerTitle: true,
          backgroundColor: AppColors.white,
          elevation: 0,
        ),
        backgroundColor: Colors.grey.shade50,
        body: RefreshIndicator(
          onRefresh: () async {
            await notifier.refreshProviders();
          },
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              children: [
                _buildBillTypeSection(
                  title: "Airtime Purchase",
                  type: BillType.airtime,
                  state: state,
                  notifier: notifier,
                ),
                const SizedBox(height: 12),
                _buildBillTypeSection(
                  title: "Data Bundle Purchase",
                  type: BillType.data,
                  state: state,
                  notifier: notifier,
                ),
                const SizedBox(height: 12),
                _buildBillTypeSection(
                  title: "Pay Electricity bills",
                  type: BillType.electricity,
                  state: state,
                  notifier: notifier,
                ),
                const SizedBox(height: 12),
                _buildBillTypeSection(
                  title: "Cable TV Subscription",
                  type: BillType.cableTV,
                  state: state,
                  notifier: notifier,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBillTypeSection({
    required String title,
    required BillType type,
    required PayBillsState state,
    required PayBillsNotifier notifier,
  }) {
    final isExpanded = state.expandedType == type;
    final hasFetched = state.providersMap.containsKey(type);
    final providers = state.providersMap[type] ?? [];
    final screenWidth = MediaQuery.of(context).size.width;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          GestureDetector(
            onTap: () => notifier.expandSection(type),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: const Color(0xFF054B99),
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: isExpanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 300),
                    child: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Content
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: isExpanded ? null : 0,
            child: AnimatedOpacity(
              opacity: isExpanded ? 1 : 0,
              duration: const Duration(milliseconds: 300),
              child: Padding(
                padding: const EdgeInsets.only(top: 20, bottom: 20),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(30, 20, 32, 20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.grey.shade300,
                    ),
                  ),
                  child: Builder(
                    builder: (_) {
                      if (!hasFetched) {
                        // 1) not yet fetched → loading spinner
                        return const Center(child: CircularProgressIndicator());
                      } else if (providers.isEmpty) {
                        // 2) fetched but empty
                        return const Center(child: Text("No providers found"));
                      } else {
                        // 3) fetched with data → grid
                        return GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: screenWidth > 360 ? 0.70 : 0.60,
                          ),
                          itemCount: providers.length,
                          itemBuilder: (_, i) {
                            final provider = providers[i];
                            return BillProviderCard(
                              provider: provider,
                              onTap: () async {
                                // notifier.selectProvider(
                                //     provider); // Keep this to cache if it works
                                // final result =
                                await Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BillingOverviewScreen(
                                      provider: provider,
                                      // billType: type,
                                    ),
                                  ),
                                );

                                // // If result indicates failure, clear and reload
                                // if (result == 'refetch') {
                                //   notifier.reset(); // Clear all
                                //   await notifier
                                //       .preloadAllProviders(); // Re-fetch
                                // }
                              },
                            );
                          },
                        );
                      }
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
