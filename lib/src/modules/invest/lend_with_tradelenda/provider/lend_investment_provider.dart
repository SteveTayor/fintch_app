import "dart:developer";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/investment/get_all_investment_plans.dart";
import "../model/investment_plan_model.dart";

final armPlansProvider = StateNotifierProvider<InvestmentPlansNotifier,
    AsyncValue<List<InvestmentPlan>>>(
  (ref) => InvestmentPlansNotifier(ref, isArm: true),
);

final lendPlansProvider = StateNotifierProvider<InvestmentPlansNotifier,
    AsyncValue<List<InvestmentPlan>>>(
  (ref) => InvestmentPlansNotifier(ref, isArm: false),
);

class InvestmentPlansNotifier
    extends StateNotifier<AsyncValue<List<InvestmentPlan>>> {
  final Ref ref;
  final bool isArm;

  InvestmentPlansNotifier(this.ref, {required this.isArm})
      : super(const AsyncLoading()) {
    fetch();
  }

  Future<void> fetch() async {
    final api = ref.read(apiServiceProvider);
    try {
      final rawPlans = isArm
          ? null
          //  await api.getAllArmInvestmentPlans()
          : await api.getAllLendaInvestmentPlans();

      final plans = rawPlans?.map(InvestmentPlan.fromApi).toList();
      state = AsyncData(plans!);
    } catch (e, st) {
      log(
        'Failed to fetch ${isArm ? "ARM" : "Lenda"} investment plans',
        error: e,
        stackTrace: st,
      );
      showErrorText(
        "Unable to load ${isArm ? "ARM" : "Lenda"} plans. Please try again.",
      );
      state = AsyncError(e, st);
    }
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    await fetch();
  }
}
