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

// class PayBillsScreen extends StatelessWidget {
//   const PayBillsScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const Placeholder();
//   }
// }

class PayBillsScreen extends ConsumerWidget {
  static const routeName = "/pay_bills";
  const PayBillsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
              allProviders.where((p) => p.type == BillType.airtime).toList(),
              ref,
              context,
            ),
            const SizedBox(height: 24),

            _buildBillTypeSection(
              'Data Bundle Purchase',
              allProviders.where((p) => p.type == BillType.data).toList(),
              ref,
              context,
            ),
            const SizedBox(height: 24),

            _buildBillTypeSection(
              'Pay Electricity bills',
              allProviders
                  .where((p) => p.type == BillType.electricity)
                  .toList(),
              ref,
              context,
            ),
            const SizedBox(height: 24),

            _buildBillTypeSection(
              'Cable TV Subscription',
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
    List<BillProvider> providers,
    WidgetRef ref,
    BuildContext context,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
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
              const Icon(
                Icons.keyboard_arrow_down,
                color: Colors.white,
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (providers.isNotEmpty)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.1,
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
                        builder: (context) =>
                            BillingOverviewScreen(provider: provider),
                      ),
                    );
                  },
                );
              },
            ),
        ],
      ),
    );
  }
}
