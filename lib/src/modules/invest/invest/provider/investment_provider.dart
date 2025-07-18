import "dart:developer";
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/investment/get_all_lenda_investment_response.dart"; // Correct model for list
import "../../../../services/api/models/investment/get_single_investment_response.dart"; // For single ID
import '../model/investment_item_model.dart';

final lendaInvestmentProvider = StateNotifierProvider<LendaInvestmentNotifier,
    AsyncValue<List<InvestmentOpportunity>>>((ref) {
  return LendaInvestmentNotifier(ref, ref.watch(apiServiceProvider));
});

final selectedInvestmentProvider =
    StateProvider<GetSingleInvestmentResponse?>((ref) {
  return null; // Initially no selection
});

final investmentDetailsProvider =
    FutureProvider.family<GetSingleInvestmentResponse?, String?>(
        (ref, id) async {
  if (id == null) {
    // Fallback to selectedInvestmentProvider if no ID is provided
    final selected = ref.watch(selectedInvestmentProvider);
    if (selected != null) return selected;
    throw Exception('No investment ID or selected investment available');
  }
  final apiService = ref.watch(apiServiceProvider);
  return await apiService.getSingleInvestment(id);
});

class LendaInvestmentNotifier
    extends StateNotifier<AsyncValue<List<InvestmentOpportunity>>> {
  final Ref ref;
  final ApiService _api;

  LendaInvestmentNotifier(this.ref, this._api) : super(const AsyncLoading()) {
    _fetchInvestments();
  }

  List<GetAllLendaInvestmentsPerUserResponse?> get rawInvestments =>
      ref.read(lendaInvestmentRawProvider).maybeWhen(
            data: (data) => data,
            orElse: () => [],
          );

  Future<void> _fetchInvestments() async {
    try {
      final response = await _api.getAllLendwithInvestmentForUser();
      final data = response.map((item) {
        return InvestmentOpportunity(
          id: item.id ?? '',
          title: item.investmentType ?? '',
          amount: '₦${item.investmentAmount?.toStringAsFixed(2) ?? '0.00'}',
          time: item.createdAt?.toIso8601String() ?? '',
          type: item.investmentType ?? 'Trade Lenda',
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

final lendaInvestmentRawProvider =
    FutureProvider<List<GetAllLendaInvestmentsPerUserResponse>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  final response = await api.getAllLendwithInvestmentForUser();
  return response; // Return as-is since it's already the correct type
});
