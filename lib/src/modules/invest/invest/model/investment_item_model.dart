// Investment Opportunity Model
import "../../../../services/api/models/investment/get_all_lenda_investment_response.dart";

class InvestmentOpportunity {
  final String id;
  final String title;
  final String amount;
  final String time;
  final String type;
  final String status;

  /// the full raw API model we fetched earlier
  final GetAllLendaInvestmentsPerUserResponse rawData;

  InvestmentOpportunity({
    required this.id,
    required this.title,
    required this.amount,
    required this.time,
    required this.type,
    required this.status,
    required this.rawData,
  });
}

enum InvestmentStatus {
  lendaLite,
  money,
  loanApplication,
}
