import "package:flutter_riverpod/flutter_riverpod.dart";

import "../model/investment_item_model.dart";

final lendaInvestmentProvider =
    FutureProvider<List<InvestmentOpportunity>>((ref) async {
  await Future.delayed(const Duration(seconds: 2));
//simulated values
  return [
    InvestmentOpportunity(
      id: '1',
      title: 'Lenda lite',
      amount: '₦500,000.00',
      time: '11:03pm',
      type: 'Trade Lenda',
      status: InvestmentStatus.lendaLite,
    ),
    InvestmentOpportunity(
      id: '2',
      title: 'Money',
      amount: '₦300,000.00',
      time: '11:03pm',
      type: 'ARM',
      status: InvestmentStatus.money,
    ),
    InvestmentOpportunity(
      id: '3',
      title: 'Loan type',
      amount: '₦600,000.00',
      time: '11:03pm',
      type: 'Loan Application',
      status: InvestmentStatus.loanApplication,
    ),
  ];
});
