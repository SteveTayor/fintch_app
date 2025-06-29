import "dart:developer";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../services/api/api_service.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../model/investment_item_model.dart";

final lendaInvestmentProvider = StateNotifierProvider<LendaInvestmentNotifier,
    AsyncValue<List<InvestmentOpportunity>>>((ref) {
  return LendaInvestmentNotifier(ref.watch(apiServiceProvider));
});

class LendaInvestmentNotifier
    extends StateNotifier<AsyncValue<List<InvestmentOpportunity>>> {
  final ApiService _api;

  LendaInvestmentNotifier(this._api) : super(const AsyncLoading()) {
    _fetchInvestments();
  }

  Future<void> _fetchInvestments() async {
    try {
      final response = await _api.getAllLendwithInvestmentForUser();

      final data = response.map((item) {
        return InvestmentOpportunity(
          id: item.id ?? '',
          title: item.investmentType ?? '',
          amount: '₦${item.investmentAmount?.toStringAsFixed(2) ?? '0.00'}',
          time: item.createdAt?.toIso8601String() ?? '',
          type: item.investmentType! ?? 'Trade Lenda',
          status: InvestmentStatus.lendaLite,
        );
      }).toList();

      state = AsyncData(data);
    } catch (e, st) {
      log('Failed to fetch Lenda investments', error: e, stackTrace: st);
      showError("Unable to load investments. Please try again.");
      state = AsyncError(e, st);
    }
  }

  Future<void> refresh() async => _fetchInvestments();
}
