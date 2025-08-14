import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/route_config.dart";
import "../../../reuseable/components/loading/show_loading.dart";
import "../../../reuseable/providers/global_provider.dart";
import "../../../reuseable/utils/show_error.dart";
import "../../../reuseable/utils/show_text.dart";
import "../../../reuseable/utils/wait.dart";
import "../../../services/api/api_service.dart";
import "../../../services/api/models/profile/create_next_of_kin_request.dart";
import "../../../services/storage/secure_storage_helper.dart";
import "../../dashboard/views/dashboard_screen.dart";
import "../../home/home/providers/home_provider.dart";
import "../../home/wallet_transaction_history/provider/wallet_transaction_provider.dart";
import "../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";

final nextOfKinInfoProvider = ChangeNotifierProvider(
  (ref) => NextOfKinInfoProvider(
    ref.read(apiServiceProvider),
    ref,
  ),
);

class NextOfKinInfoProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  NextOfKinInfoProvider(this._service, this._ref);

  final formKey = GlobalKey<FormState>();
  bool shouldUpdate = false;

  String? gender;
  String? relationship;

  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final addressCtrl = TextEditingController();

  void onGenderChanged(String? value) {
    if (value == null) return;
    gender = value;
    notifyListeners();
  }

  void onRelationshipChanged(String? value) {
    if (value == null) return;
    relationship = value;
    notifyListeners();
  }

  Future<void> onSaveAndContinue() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are required");

    try {
      showLoading("Uploading");
      await _service.createNextOfKin(
        CreateNextOfKinRequest(
          firstName: firstNameCtrl.text.trim(),
          lastName: lastNameCtrl.text.trim(),
          gender: gender!,
          relationship: relationship!,
          email: emailCtrl.text.trim(),
          phoneNumber: phoneCtrl.text.trim(),
          address: addressCtrl.text.trim(),
        ),
      );
      if (shouldUpdate) {
        // await _ref.read(globalProvider.notifier).getLoanDetails();
        await _ref.read(globalProvider.notifier).getLoanDetails();
        showText("Next of kin updated successfully");
        return navigator.pop();
      }
      showLoading("Loading account data...");
      final profileRes = await _service.getProfile();
      final walletRes = await _service.getWallet();

      final home = _ref.refresh(homeProvider);

      await wait(350); // just like in login flow

      if (profileRes.accountType == "Business") {
        final businessRes = await _service.getBusinessProfile();
        if (businessRes.id != null) {
          home.businessProfile = businessRes;
        }
      }

      home.userProfile = profileRes;
      home.wallet = walletRes;
      // ⬆️ END: Rehydrate provider state

      cancelLoading();

      // ⬇️ Navigate to PIN setup
      // unawaited(
      //   navigator.pushNamedAndRemoveUntil(
      //     SetTransactionPinScreen.routeName,
      //     (_) => false,
      //   ),
      // );
      showText("Next of kin added successfully");

      // --- Check server/local PIN status and choose correct flow ---
      try {
        showLoading("Checking transaction PIN...");
        final pinRes = await _service.checkTransactionPin();
        final hasNoPin = pinRes.error || !(pinRes.data.hasPin ?? false);

        final localPin = await SecureStorageHelper.instance.getTransactionPin();

        cancelLoading();

        if (hasNoPin) {
          // No PIN on server — user needs to create one
          return unawaited(
            navigator.pushNamed(
              SetTransactionPinScreen.routeName,
              arguments: false,
            ),
          );
        }

        // Server has a PIN. If we don't have it locally, route to the 'verify/import' flow.
        if (localPin == null) {
          return unawaited(
            navigator.pushNamed(
              SetTransactionPinScreen.routeName,
              arguments: true,
            ),
          );
        }

        await _initializeGlobalData();

        // Sync HomeProvider with GlobalProvider
        await _syncHomeProvider();

        // Both server and local PIN present — proceed to dashboard
        return unawaited(
          navigator.pushNamedAndRemoveUntil(
            DashboardScreen.routeName,
            (_) => false,
          ),
        );
      } catch (e) {
        cancelLoading();
        debugPrint("Pin check failed after adding next-of-kin: $e");
        // Conservative fallback: ask user to create PIN
        return unawaited(
          navigator.pushNamed(
            SetTransactionPinScreen.routeName,
            arguments: false,
          ),
        );
      }
    } catch (e, st) {
      cancelLoading();
      final msg = e.toString();
      if (msg.contains("Too many requests") ||
          msg.contains("ThrottlerException:")) {
        showError("Too many requests.");
      } else {
        showError(e);
        debugPrint("Login error: $e");
        debugPrint("StackTrace: $st");
      }
    }
  }

  Future<void> _initializeGlobalData() async {
    final globalProv = _ref.read(globalProvider.notifier);
    // Fetch all critical data concurrently
    await Future.wait([
      globalProv.getProfileDetails(),
      globalProv.getInvestmentBalance(),
      globalProv.getLoanStatistics(),
      globalProv.getLoanBalance(),
      globalProv.getLoans(),
      globalProv.getGuarantors(),
      globalProv.getLoanDetails(),
    ]);
    // Fetch recent transactions
    await _ref.read(transactionHistoryProvider).loadTransactions();
  }

  // Sync HomeProvider with GlobalProvider data
  Future<void> _syncHomeProvider() async {
    final globalState = _ref.read(globalProvider);
    final home = _ref.read(homeProvider);

    // Set userProfile
    for (int attempt = 1; attempt <= 3; attempt++) {
      try {
        final profileDetails = globalState.profileDetails.valueOrNull;
        if (profileDetails != null) {
          home.userProfile = profileDetails;
          break;
        }
        await _ref.read(globalProvider.notifier).getProfileDetails();
      } catch (e) {
        print("Attempt $attempt: Error fetching profile details: $e");
        if (attempt == 3) {}
        await wait(200);
      }
    }

    // Set businessProfile if applicable
    if (home.userProfile?.accountType == "Business") {
      for (int attempt = 1; attempt <= 3; attempt++) {
        try {
          showLoading("Fetching business profile");
          final businessRes =
              await _ref.read(apiServiceProvider).getBusinessProfile();
          home.businessProfile = businessRes;
          break;
        } catch (e) {
          print("Attempt $attempt: Error fetching business profile: $e");
          if (attempt == 3) {}
          await wait(200);
        }
      }
    }

    // Set wallet
    for (int attempt = 1; attempt <= 3; attempt++) {
      try {
        final walletBalance = globalState.walletBalance.valueOrNull;
        if (walletBalance != null) {
          final walletRes = await _ref.read(apiServiceProvider).getWallet();
          home.wallet = walletRes;
          break;
        }
        _ref.read(globalProvider.notifier).repeatedlyCallBalance();
      } catch (e) {
        print("Attempt $attempt: Error fetching wallet: $e");
        if (attempt == 3) {
          print("Final attempt failed, skipping update.");
        }

        // home.wallet = GetWalletResponse(
        //     error: true, message: "Failed to fetch wallet", data: null);

        await wait(200);
      }
    }

    // Set loanStatistics
    for (int attempt = 1; attempt <= 3; attempt++) {
      try {
        final loanStatistics = globalState.loanStatistics.valueOrNull;
        if (loanStatistics != null) {
          home.loanStatistics = loanStatistics;
          break;
        }
        await _ref.read(globalProvider.notifier).getLoanStatistics();
      } catch (e) {
        print("Attempt $attempt: Error fetching loan statistics: $e");
        if (attempt == 3) {
          // home.loanStatistics =
          //     GetLoanStatisticsResponse(totalPaidLoanAmount: 0);
        }
        await wait(200);
      }
    }
  }
}
