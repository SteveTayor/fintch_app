import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/api/models/profile/get_profile_response.dart";
import "../../../../services/api/models/wallet/get_wallet_response.dart";
import "../../../profiles/complete_your_profile/views/complete_your_profile_screen.dart";
import "../../pay_bills/views/pay_bills_screen.dart";
import "../../transfer_funds/providers/transfer_funds_provider.dart";
import "../../transfer_funds/views/transfer_funds_screen.dart";
import "../views/dialogs/fund_wallet_dialog.dart";
import "../views/dialogs/make_transfer_dialog.dart";

final homeProvider = ChangeNotifierProvider((ref) => HomeProvider(ref));

class HomeProvider extends ChangeNotifier {
  final Ref _ref;
  HomeProvider(this._ref) {
    pageController.addListener(_listenToPageEvents);
  }
  int currentIndex = 0;

  late GetProfileResponse userProfile;
  late GetBusinessProfileResponse businessProfile;
  late GetWalletResponse wallet;

  final pageController = PageController();

  void _listenToPageEvents() {
    currentIndex = pageController.page?.round() ?? 0;
    notifyListeners();
  }

  void onFundWallet() {
    showLendaDialog(
      dialog: FundWalletDialog(wallet.data!.wallet.walletIdAccountNumber),
    );
  }

  void onMakeTransfer() {
    showLendaDialog(dialog: const MakeTransferDialog());
  }

  void onTransferToBank({required bool isIntra}) {
    var provider = _ref.refresh(transferFundsProvider);
    provider.transferIsIntra = isIntra;
    navigator.pushNamed(TransferFundsScreen.routeName);
  }

  void onBillPayment() {
    navigator.pushNamed(PayBillsScreen.routeName);
  }

  Future<void> onCompleteProfile() async {
    await navigator.pushNamed(CompleteYourProfileScreen.routeName);
  }
}
