import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/app_assets.dart";
import "../../../reuseable/components/app_scaffold.dart";
import "../../../reuseable/providers/global_provider.dart";
import "../../home/home/views/home_view.dart";
import "../../invest/invest/views/invest_view.dart";
import "../../loan/loan/views/loan_view.dart";
import "../../more/more/views/more_view.dart";
import "components/nav_dest.dart";

class DashboardScreen extends ConsumerStatefulWidget {
  static const routeName = "/base";
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends ConsumerState<DashboardScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = ref.read(globalProvider.notifier);
      provider.repeatedlyCallBalance();
      provider.getLoanDetails();
      provider.getGuarantors();
      provider.getLoans();
    });
    super.initState();
  }

  void onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: const [
          HomeView(),
          LoanView(),
          InvestView(),
          MoreView(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: onDestinationSelected,
        height: 70,
        destinations: [
          NavDest(icon: AppAssets.homeTabIcon, label: "Home"),
          NavDest(icon: AppAssets.lendaTabIcon, label: "Loan"),
          NavDest(icon: AppAssets.investTabIcon, label: "Invest"),
          NavDest(icon: AppAssets.moreTabIcon, label: "More"),
        ],
      ),
    );
  }
}
