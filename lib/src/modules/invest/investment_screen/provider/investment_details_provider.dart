import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:developer';

import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/investment/get_single_investment_response.dart";

final investmentDetailsScreenProvider = StateNotifierProvider<
    InvestmentDetailsNotifier, AsyncValue<GetSingleInvestmentResponse?>>(
  (ref) => InvestmentDetailsNotifier(ref, ref.watch(apiServiceProvider)),
);

class InvestmentDetailsNotifier
    extends StateNotifier<AsyncValue<GetSingleInvestmentResponse?>> {
  final Ref ref;
  final ApiService _api;

  InvestmentDetailsNotifier(this.ref, this._api) : super(const AsyncLoading());

  Future<bool> fetchInvestment(String? id) async {
    if (id == null) {
      state = const AsyncData(null);
      return false;
    }
    state = const AsyncLoading();
    try {
      final response = await _api.getSingleInvestment(id).timeout(
            const Duration(seconds: 30),
            onTimeout: () => throw Exception('API call timed out'),
          );
      state = AsyncData(response);
      return true;
    } catch (e, st) {
      log('❌ fetchInvestment error: $e', error: e, stackTrace: st);
      showError('Unable to load investment details. Please try again.\n\n($e)');
      state = AsyncError(e, st);
      return false;
    }
  }
}
