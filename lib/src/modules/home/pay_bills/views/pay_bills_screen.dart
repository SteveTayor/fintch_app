import "package:flutter/cupertino.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../provider/paybills_provider.dart";
import "../state/bill_model.dart";
import "../state/paybills_model.dart";
import "components/billing_overview_screen.dart";
import "components/billprovider_card.dart";

class PayBillsScreen extends ConsumerStatefulWidget {
  static const routeName = "/pay_bills";
  const PayBillsScreen({super.key});

  @override
  ConsumerState<PayBillsScreen> createState() => _PayBillsScreenState();
}

class _PayBillsScreenState extends ConsumerState<PayBillsScreen> {
  // Track which section is currently expanded
  BillType? expandedSection;

  @override
  Widget build(BuildContext context) {
    final allProviders = ref.watch(billProvidersProvider);
    final billPaymentState = ref.watch(billPaymentProvider);

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText('PAY BILLS'),
        centerTitle: true,
        backgroundColor: AppColors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.grey.shade50,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bill Type Categories
            _buildBillTypeSection(
              'Airtime Purchase',
              BillType.airtime,
              allProviders.where((p) => p.type == BillType.airtime).toList(),
              ref,
              context,
            ),
            const SizedBox(height: 12),

            _buildBillTypeSection(
              'Data Bundle Purchase',
              BillType.data,
              allProviders.where((p) => p.type == BillType.data).toList(),
              ref,
              context,
            ),
            const SizedBox(height: 12),

            _buildBillTypeSection(
              'Pay Electricity bills',
              BillType.electricity,
              allProviders
                  .where((p) => p.type == BillType.electricity)
                  .toList(),
              ref,
              context,
            ),
            const SizedBox(height: 12),

            _buildBillTypeSection(
              'Cable TV Subscription',
              BillType.cableTV,
              allProviders.where((p) => p.type == BillType.cableTV).toList(),
              ref,
              context,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBillTypeSection(
    String title,
    BillType billType,
    List<BillProvider> providers,
    WidgetRef ref,
    BuildContext context,
  ) {
    final isExpanded = expandedSection == billType;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header (always visible)
          GestureDetector(
            onTap: () {
              setState(() {
                // Toggle expansion: if already expanded, collapse; otherwise expand this section
                expandedSection = isExpanded ? null : billType;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xFF054B99),
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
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

          // Provider cards (only visible when expanded)
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: isExpanded ? null : 0,
            child: AnimatedOpacity(
              opacity: isExpanded ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 300),
              child: isExpanded && providers.isNotEmpty
                  ? Padding(
                      padding: const EdgeInsets.only(top: 20, bottom: 20),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(30, 20, 32, 20),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 1,
                          ),
                        ),
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 1,
                          ),
                          itemCount: providers.length,
                          itemBuilder: (context, index) {
                            final provider = providers[index];
                            return BillProviderCard(
                              provider: provider,
                              onTap: () {
                                ref
                                    .read(billPaymentProvider.notifier)
                                    .selectProvider(provider);
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => BillingOverviewScreen(
                                        provider: provider),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}
