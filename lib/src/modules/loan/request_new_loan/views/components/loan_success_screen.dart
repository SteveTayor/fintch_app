import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../configs/route_config.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../dashboard/providers/dashboard_provider.dart";
import "../../../../dashboard/views/dashboard_screen.dart";
import "loan_success_content.dart";

class LoanSuccessScreen extends ConsumerStatefulWidget {
  static const routeName = "/loan_success_verified";
  const LoanSuccessScreen({super.key});
  @override
  _LoanSuccessScreenState createState() => _LoanSuccessScreenState();
}

class _LoanSuccessScreenState extends ConsumerState<LoanSuccessScreen> {
  @override
  void initState() {
    super.initState();
    // wait 4 seconds, then send user to dashboard tab #2
    Future.delayed(const Duration(seconds: 3), () {
      ref.read(dashboardProvider.notifier).onDestinationSelected(0);
      navigator.pushNamedAndRemoveUntil(
        DashboardScreen.routeName,
        (route) => false,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const AppScaffold(
      body: Column(
        children: [
          Expanded(
            child: LoanSuccessScreenContent(),
          ),
          SizedBox(height: 70),
        ],
      ),
    );
  }
}
