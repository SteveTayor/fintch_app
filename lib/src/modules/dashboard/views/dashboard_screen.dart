import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/app_assets.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/components/inactivity_wrapper.dart";
import "../../../services/inactivity/inactivity_service.dart";
import "../../home/home/views/home_view.dart";
import "../../invest/invest/views/invest_view.dart";
import "../../loan/loan/views/loan_view.dart";
import "../../more/more/views/more_view.dart";
import "../providers/dashboard_provider.dart";
import "components/nav_dest.dart";

class DashboardScreen extends ConsumerStatefulWidget {
  static const routeName = "/base";
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends ConsumerState<DashboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(dashboardProvider).init();
    });
  }

  @override
  void dispose() {
    // Clean up inactivity service when app is disposed
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = ref.watch(dashboardProvider);

    return InactivityWrapper(
      child: AppScaffold(
        canPop: false,
        body: IndexedStack(
          index: provider.selectedIndex,
          children: const [
            HomeView(),
            LoanView(),
            InvestView(),
            MoreView(),
          ],
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: provider.selectedIndex,
          onDestinationSelected: provider.onDestinationSelected,
          height: 70,
          destinations: [
            NavDest(icon: AppAssets.homeTabIcon, label: "Home"),
            NavDest(icon: AppAssets.lendaTabIcon, label: "Loan"),
            NavDest(icon: AppAssets.investTabIcon, label: "Invest"),
            NavDest(icon: AppAssets.moreTabIcon, label: "More"),
          ],
        ),
      ),
    );
  }
}
