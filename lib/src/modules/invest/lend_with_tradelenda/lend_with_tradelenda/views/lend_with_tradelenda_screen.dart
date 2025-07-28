import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../component/recommendation_plan_listitem.dart";

class InvestmentPlansScreen extends ConsumerWidget {
  static const routeName = "/investment_plans";

  final bool isArm;
  const InvestmentPlansScreen({required this.isArm, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InactivityWrapper(
      child: Scaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          centerTitle: true,
          title: Text(
            isArm ? "Save with ARM" : "Lend with Trade Lenda",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        body: InvestmentRecommendedPlansList(isArm: isArm),
      ),
    );
  }
}
