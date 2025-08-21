import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/wait.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/api/models/bvn/bvn_response.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../home/home/providers/home_provider.dart";
import "../../../home/wallet_transaction_history/provider/wallet_transaction_provider.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../../account_type/views/account_type_screen.dart";
import "../../business_details/views/business_details_screen.dart";
import "../../identity_verification/views/identity_verification_screen.dart";
import "../../next_of_kin_info/views/next_of_kin_info_screen.dart";

final bvnValidationProvider = Provider(
  (ref) => BvnValidationProvider(ref.read(apiServiceProvider), ref),
);

class BvnValidationProvider {
  final ApiService _service;
  Ref _ref;
  BvnValidationProvider(this._service, this._ref);

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final bvnCtrl = TextEditingController();

  BvnData? bvnDetails;

  bool _hasValidated = false;

  void onChanged(String? bvn) {
    if (bvn == null) return;
    if (bvn.length == 11) {
      FocusManager.instance.primaryFocus?.unfocus();
      onValidate();
    }
  }

  // void _moveToProfileScreen() {

  //   unawaited(navigator.pushNamed(PhotoCaptureScreen.routeName));
  // }
  Future<void> _moveToProfileScreen() async {
    try {
      showLoading("Fetching your profile");
      final apiService = _ref.read(apiServiceProvider);
      final profileRes = await apiService.getProfile();

      if (profileRes.isLivenessDone == false) {
        cancelLoading();
        return unawaited(navigator.pushNamed(PhotoCaptureScreen.routeName));
      }

      // Step 1: Check accountId
      if (profileRes.id == null) {
        cancelLoading();
        return unawaited(
          navigator.pushReplacementNamed(AccountTypeScreen.routeName),
        );
      }

      // Step 2: Update home provider with user profile
      _ref.read(homeProvider).userProfile = profileRes;

      // Step 3: Get business profile for business accounts
      GetBusinessProfileResponse? businessRes;
      if (profileRes.accountType == "Business") {
        showLoading("Fetching your business profile");
        businessRes = await apiService.getBusinessProfile();
        if (businessRes.id == null) {
          cancelLoading();
          return unawaited(
            navigator.pushReplacementNamed(BusinessDetailsScreen.routeName),
          );
        }
      }

      // Step 4: Check next of kin details
      try {
        final loanRes = await apiService.getLoanDetails();
        if (loanRes?.nextOfKinDetails == null) {
          cancelLoading();
          return unawaited(
            navigator.pushReplacementNamed(NextOfKinInfoScreen.routeName),
          );
        }
      } catch (e) {
        cancelLoading();
        showError(e);
        return;
      }

      // Step 5: Check transaction PIN and local storage
      try {
        showLoading("Checking transaction PIN...");
        final pinRes = await apiService.checkTransactionPin();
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

        // Both server and local PIN present — initialize data and proceed to dashboard
        await _initializeGlobalData();

        // Sync HomeProvider with GlobalProvider
        await _syncHomeProvider(businessRes);

        return unawaited(
          navigator.pushNamedAndRemoveUntil(
            DashboardScreen.routeName,
            (_) => false,
          ),
        );
      } catch (e) {
        cancelLoading();
        debugPrint("Pin check failed after selfie capture: $e");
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

  Future<void> onValidate() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    if (_hasValidated) return _moveToProfileScreen();

    try {
      showLoading("Validating");
      var res = await _service.validateBvn(bvnCtrl.text.trim());
      if (res.error) throw TradeLendaException(res.message!);
      bvnDetails = res.validBvnResult!;
      unawaited(_moveToProfileScreen());

      _hasValidated = true;
    } catch (e) {
      final errorMessage = e.toString().toLowerCase();
      if (errorMessage.contains("bvn not found")) {
        showError("BVN not found");
      } else {
        showError(e);
      }
    }
  }

  void clear() {
    bvnCtrl.clear();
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

  Future<void> _syncHomeProvider(
      GetBusinessProfileResponse? businessRes) async {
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
        debugPrint("Attempt $attempt: Error fetching profile details: $e");
        if (attempt == 3) {
          debugPrint("Final attempt failed, skipping profile update.");
        }
        await wait(200);
      }
    }

    // Set businessProfile if applicable
    if (home.userProfile?.accountType == "Business" && businessRes != null) {
      home.businessProfile = businessRes;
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
        debugPrint("Attempt $attempt: Error fetching wallet: $e");
        if (attempt == 3) {
          debugPrint("Final attempt failed, skipping wallet update.");
        }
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
        debugPrint("Attempt $attempt: Error fetching loan statistics: $e");
        if (attempt == 3) {
          debugPrint("Final attempt failed, skipping loan statistics update.");
        }
        await wait(200);
      }
    }
  }
}
