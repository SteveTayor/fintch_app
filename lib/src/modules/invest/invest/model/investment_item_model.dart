// Investment Opportunity Model
class InvestmentOpportunity {
  final String id;
  final String title;
  final String amount;
  final String time;
  final String type;
  final InvestmentStatus status;

  InvestmentOpportunity({
    required this.id,
    required this.title,
    required this.amount,
    required this.time,
    required this.type,
    required this.status,
  });
}

enum InvestmentStatus {
  lendaLite,
  money,
  loanApplication,
}
