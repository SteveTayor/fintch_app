import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/app_assets.dart";
import "../../../configs/theme/app_colors.dart";
import "../../../reuseable/components/app_bar_text.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/components/app_svg_image.dart";
import "../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../../reuseable/components/inactivity_wrapper.dart";
import "../../../reuseable/utils/extensions/context_extension.dart";
import "../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../reuseable/utils/extensions/num_extension.dart";
import "../../../services/api/models/investment/get_all_lenda_investment_response.dart";
import "../../../services/api/models/investment/get_single_investment_response.dart";

import "../../../services/inactivity/inactivity_service.dart";
import "../invest/provider/investment_provider.dart";
import "../top_up_investment/views/topUp_investment.dart";
import "components/redeem_investment.dart";
import "provider/investment_details_provider.dart";

// Helper function to convert GetSingleInvestmentResponse to GetAllLendaInvestmentsPerUserResponse
GetAllLendaInvestmentsPerUserResponse? convertToAllLendaResponse(
  GetSingleInvestmentResponse? single,
) {
  if (single == null) return null;
  return GetAllLendaInvestmentsPerUserResponse(
    id: single.id,
    userId: single.userId,
    firstName: single.firstName,
    lastName: single.lastName,
    walletIdNumber: single.walletIdNumber,
    investmentType: single.investmentType,
    investmentTenor: single.investmentTenor,
    monthlyReturn: single.monthlyReturn,
    dailyReturn: single.dailyReturn,
    totalReturn: single.totalReturn,
    investmentAmount: single.investmentAmount,
    topUpAmount: single.topUpAmount,
    redemptionAmount: single.redemptionAmount,
    transferCode: single.transferCode,
    referenceCode: single.referenceCode,
    investmentStatus: single.investmentStatus,
    interestRate: single.interestRate,
    trackingId: single.trackingId,
    expectedReturnDate: single.expectedReturnDate,
    otp: single.otp,
    createdAt: single.createdAt,
    updatedAt: single.updatedAt,
    v: single.v,
    otpExpiryDate: single.otpExpiryDate,
    redemptionStatus: single.redemptionStatus,
    serviceCharge: single.serviceCharge,
  );
}

class InvestmentDetailsScreen extends ConsumerStatefulWidget {
  static const routeName = "/investment_details";
  const InvestmentDetailsScreen({super.key});
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _InvestmentDetailsScreenState();
}

class _InvestmentDetailsScreenState
    extends ConsumerState<InvestmentDetailsScreen> {
  @override
  void initState() {
    super.initState();
    final id = ref.read(selectedInvestmentProvider)?.id;
    if (id != null) {
      // schedule it right away
      Future.microtask(() => ref
          .read(investmentDetailsScreenProvider.notifier)
          .fetchInvestment(id));
    }
  }

  @override
  void dispose() {
    // Clean up inactivity service when app is disposed
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Get the cached selection from InvestView
    final cachedSingle = ref.watch(selectedInvestmentProvider);
    final initialInvestment = convertToAllLendaResponse(cachedSingle);

    // Fetch fresh data using the new provider
    final state = ref.watch(investmentDetailsScreenProvider);
    final notifier = ref.read(investmentDetailsScreenProvider.notifier);

    return state.when(
      data: (single) {
        if (single == null && initialInvestment == null) {
          return InactivityWrapper(
            child: AppScaffold(
              appBar: _buildAppBar(),
              body: const Center(child: Text('No investment data available')),
            ),
          );
        }
        // Use fresh data if available, fall back to cached
        final investment =
            convertToAllLendaResponse(single) ?? initialInvestment!;

        return InactivityWrapper(
          child: AppScaffold(
            appBar: _buildAppBar(),
            body: Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFD9DBE9)),
                        color: const Color(0xFFD9DBE9).withOpacity(0.5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            AppSvgImage(AppAssets.investmentDetailsIcon),
                            Text(
                              "Lend with us for ",
                              style: context.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "${investment.firstName?.toUpperCase() ?? ''} ${investment.lastName?.toUpperCase() ?? ''}",
                              style: context.textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              "₦${(investment.investmentAmount?.toDouble() ?? 0.0).toMoneyFormat}",
                              style: context.textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                fontSize: 32,
                                color: AppColors.primary,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              investment.investmentStatus ?? "N/A",
                              style: context.textTheme.bodySmall?.copyWith(
                                color: _getStatusColor(
                                  investment.investmentStatus ?? "N/A",
                                ),
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              "On ${investment.createdAt?.formatDateForUser ?? ''} at ${investment.createdAt?.formatTimeForUser ?? ''}",
                              style: context.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildDetailRow(
                    "Investment Plan",
                    investment.investmentType ?? "N/A",
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    "Investment Tenor",
                    investment.investmentTenor ?? "N/A",
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    "Investment Interest Rate",
                    investment.interestRate ?? "N/A",
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    "Commencement Date",
                    investment.createdAt?.formatDateTimeForUser ?? "N/A",
                  ),
                  const SizedBox(height: 12),
                  _buildDetailRow(
                    "Initial Investment Amount",
                    "₦${(investment.investmentAmount?.toDouble() ?? 0.0).toMoneyFormat}",
                  ),
                  const SizedBox(height: 16),
                  _buildAdditionalDetails(investment),
                  _buildMoreActionsCard(context, ref, investment.id!),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        );
      },
      loading: () => InactivityWrapper(
        child: AppScaffold(
          appBar: _buildAppBar(),
          body: const Center(child: CircularProgressIndicator()),
        ),
      ),
      error: (error, stack) => InactivityWrapper(
        child: AppScaffold(
          appBar: _buildAppBar(),
          body: Center(child: Text('Error loading: $error')),
        ),
      ),
    );
  }

  AppBar _buildAppBar() => AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText("INVESTMENT DETAILS"),
        centerTitle: true,
        backgroundColor: AppColors.white,
        elevation: 2,
      );

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF888888),
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 18),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF333333),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "successful":
      case "completed":
      case "active":
        return Colors.green;
      case "pending":
        return Colors.orange;
      case "failed":
      case "closed":
      case "declined":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  Widget _buildAdditionalDetails(
    GetAllLendaInvestmentsPerUserResponse investment,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
          "Total Investment Amount",
          '₦${investment.totalReturn?.toMoneyFormat ?? '0.00'}',
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Monthly Return",
          "₦${(investment.monthlyReturn?.toDouble() ?? 0.0).toMoneyFormat}",
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Daily Return",
          '₦${investment.dailyReturn?.toMoneyFormat ?? '0.00'}',
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Total Redeemed Amount",
          '₦${investment.redemptionAmount?.toMoneyFormat ?? '0.00'}',
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Total Top-up Amount",
          "₦${(investment.topUpAmount?.toDouble() ?? 0.0).toMoneyFormat}",
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Total Expected Return",
          '₦${investment.totalReturn?.toMoneyFormat ?? '0.00'}',
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Accrued Interest",
          "₦${(investment.totalReturn != null && investment.investmentAmount != null) ? (investment.totalReturn! - investment.investmentAmount!).toMoneyFormat : '0.00'}",
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Service Charge",
          "₦${(investment.serviceCharge ?? 0.0).toMoneyFormat}",
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Referrer ID",
          investment.referenceCode ?? investment.trackingId ?? "N/A",
        ),
        const SizedBox(height: 60),
      ],
    );
  }

  Widget _buildMoreActionsCard(
    BuildContext context,
    WidgetRef ref,
    String investmentId,
  ) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFD9DBE9)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: AppOutlinedButton(
                    text: 'Top-Up',
                    onPressed: investmentId.isEmpty
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => InvestmentTopUpScreen(
                                  investmentId: investmentId,
                                ),
                              ),
                            );
                          },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: AppOutlinedButton(
                    text: 'Redeem Investment',
                    onPressed: investmentId.isEmpty
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => RedeemInvestmentScreen(
                                  investmentId: investmentId,
                                ),
                              ),
                            );
                          },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
