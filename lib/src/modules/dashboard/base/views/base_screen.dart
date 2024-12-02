import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../home/views/home_view.dart";
import "../../invest/views/invest_view.dart";
import "../../loan/views/loan_view.dart";
import "../../more/views/more_view.dart";
import "components/nav_dest.dart";

class BaseScreen extends ConsumerStatefulWidget {
  static const routeName = "/";
  // static const routeName = "/base";
  const BaseScreen({super.key});

  @override
  ConsumerState<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends ConsumerState<BaseScreen> {
  int _selectedIndex = 0;

  void onDestinationSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          const HomeView(),
          LoanView(),
          const InvestView(),
          const MoreView(),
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
