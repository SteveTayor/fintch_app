import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/app_assets.dart";
import "../../../configs/theme/app_colors.dart";
import "../../../reuseable/components/app_bar_text.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/components/app_svg_image.dart";
import "../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../../reuseable/utils/extensions/context_extension.dart";
import "../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../reuseable/utils/extensions/num_extension.dart";
import "../../../services/api/models/investment/get_all_lenda_investment_response.dart"; // Match this model
import "../../../services/api/models/investment/get_single_investment_response.dart";
import "../invest/provider/investment_provider.dart";
import "../top_up_investment/provider/top_up_investment_provider.dart";
import "../top_up_investment/views/topUp_investment.dart";
import "components/redeem_investment.dart";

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

class InvestmentDetailsScreen extends ConsumerWidget {
  static const routeName = "/investment_details";

  const InvestmentDetailsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Convert the selected investment to the expected model
    final singleInvestment = ref.watch(selectedInvestmentProvider);
    final investment = convertToAllLendaResponse(singleInvestment) ??
        singleInvestment as GetAllLendaInvestmentsPerUserResponse?;

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText("INVESTMENT DETAILS"),
        centerTitle: true,
        backgroundColor: AppColors.white,
        elevation: 2,
      ),
      body: investment == null
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16),
              child: ListView(
                // crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Investment Title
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
                            AppSvgImage(
                              AppAssets.investmentDetailsIcon,
                            ),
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
                  // Investment Amount
                  _buildDetailRow(
                    "Investment Plan",
                    investment.investmentType ?? "N/A",
                  ),
                  const SizedBox(height: 12),
                  // Investment Tenor
                  _buildDetailRow(
                    "Investment Tenor",
                    investment.investmentTenor ?? "N/A",
                  ),
                  const SizedBox(height: 12),
                  // Status
                  _buildDetailRow(
                    "Investment Interest Rate",
                    investment.interestRate ?? "N/A",
                  ),
                  const SizedBox(height: 12),
                  // Interest Rate
                  _buildDetailRow(
                    "Commencement Date",
                    investment.createdAt?.formatDateTimeForUser ?? "N/A",
                  ),
                  const SizedBox(height: 12),
                  // Expected Return Date
                  _buildDetailRow(
                    "Initial Investment Amount",
                    "₦${(investment.investmentAmount?.toDouble() ?? 0.0).toMoneyFormat}",
                  ),
                  const SizedBox(height: 16),
                  // Additional Details
                  _buildAdditionalDetails(investment),
                  _buildMoreActionsCard(context, ref),
                  const SizedBox(height: 40),
                ],
              ),
            ),
    );
  }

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
        SizedBox(width: 18),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            // softWrap: true,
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
          "₦${(investment.totalReturn! - investment.investmentAmount!).toMoneyFormat}",
        ), // Approximation
        const SizedBox(height: 12),
        _buildDetailRow(
          "Service Charge",
          "₦${(investment.serviceCharge ?? 0.0).toMoneyFormat}",
        ),
        const SizedBox(height: 12),
        _buildDetailRow(
          "Referrer ID",
          investment.referenceCode ?? investment.trackingId!,
        ),
        const SizedBox(height: 60),
      ],
    );
  }

  Widget _buildMoreActionsCard(BuildContext context, WidgetRef ref) {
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
                    onPressed: () {
                      // Handle top-up action
                      //  notifier.isLoading
                      //     ? null
                      //     : () => ref
                      //         .read(batchedTransactionProvider.notifier)
                      //         .navigateToDashboard()
                      final selected = ref.watch(selectedInvestmentProvider);
                      final investmentId = selected?.id ?? '';

                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => InvestmentTopUpScreen(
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
                    onPressed: () {
                      // Handle top-up action
                      //  notifier.isLoading
                      //     ? null
                      //     : () => ref
                      //         .read(batchedTransactionProvider.notifier)
                      //         .navigateToDashboard()
                      final selected = ref.watch(selectedInvestmentProvider);
                      final investmentId = selected?.id ?? '';

                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => RedeemInvestmentScreen(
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
