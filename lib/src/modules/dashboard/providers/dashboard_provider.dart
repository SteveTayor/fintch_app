import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../reuseable/providers/global_provider.dart";

final dashboardProvider = ChangeNotifierProvider(
  (ref) => DashboardProvider(ref),
);

class DashboardProvider extends ChangeNotifier {
  final Ref _ref;
  DashboardProvider(this._ref);

  int selectedIndex = 0;

  void init() {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final provider = _ref.read(globalProvider.notifier);
      // provider.repeatedlyCallBalance();
      // provider.getLoanDetails();
      // provider.getGuarantors();
      // provider.getLoans();
      // provider.getLoanBalance();
      // provider.getLoanStatistics();
      // Step 1: Kick off balance loop separately
      provider.repeatedlyCallBalance();

      // Step 2: Call multiple endpoints in parallel
      await Future.wait(
        [
          provider.getLoanDetails(),
          provider.getGuarantors(),
          provider.getLoans(),
          provider.getLoanBalance(),
          provider.getLoanStatistics(),
        ],
        eagerError: true,
      );
    });
  }
//   void init() {
//   WidgetsBinding.instance.addPostFrameCallback((_) {
//     _ref.listen(
//       globalProvider,
//       (_, __) {
//         final provider = _ref.read(globalProvider.notifier);
//         provider.repeatedlyCallBalance();
//         provider.getLoanDetails();
//         provider.getGuarantors();
//         provider.getLoans();
//         provider.getLoanBalance();
//         provider.getLoanStatistics();
//       },
//       fireImmediately: true,
//     );
//   });
// }

  void onDestinationSelected(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  void reset() {
    selectedIndex = 0;
    notifyListeners();
  }
}
