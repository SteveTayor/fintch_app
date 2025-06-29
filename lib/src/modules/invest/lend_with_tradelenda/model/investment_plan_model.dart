import '../../../../reuseable/utils/extensions/num_extension.dart';
import '../../../../services/api/models/investment/get_all_investment_plans.dart';

class InvestmentPlan {
  final String title;
  final String subtitle;
  final String amount; // Default to minAmount for display
  final AmountRange? amountRange;
  final bool trendDirectionIsUp;

  InvestmentPlan({
    required this.title,
    required this.subtitle,
    required this.amount,
    this.amountRange,
    this.trendDirectionIsUp = true,
  });

  factory InvestmentPlan.fromApi(GetAllLendaInvestmentsPlanResponse plan) {
    final rate = plan.interestRate ?? 0;
    return InvestmentPlan(
      title: plan.investmentName ?? '',
      subtitle: '$rate% ANNUAL',
      amount: '${plan.amountRange?.minAmount?.toMoneyFormat ?? '0.00'}',
      amountRange: plan.amountRange,
      trendDirectionIsUp: rate >= 2,
    );
  }
}
