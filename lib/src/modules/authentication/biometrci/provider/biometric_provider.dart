import "dart:async";

import "package:firebase_auth/firebase_auth.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:local_auth/local_auth.dart";

import "../../../../configs/prefs/user_prefs.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/wait.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/api/models/loan/get_loan_statistics_response.dart";
import "../../../../services/api/models/profile/get_profile_response.dart";
import "../../../../services/api/models/wallet/get_wallet_response.dart";
import "../../../../services/storage/key_value_storage.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../home/home/providers/home_provider.dart";
import "../../../home/wallet_transaction_history/provider/wallet_transaction_provider.dart";
import "biometric_service.dart";

final biometricSetupProvider = Provider(
  (ref) => BiometricSetupProvider(ref.read(biometricServiceProvider), ref),
);

class BiometricSetupProvider {
  final BiometricService _biometricService;
  final Ref _ref;

  BiometricSetupProvider(this._biometricService, this._ref);

  Future<void> onSetupBiometric({String? userPassword}) async {
    try {
      final bool isAvailable = await _biometricService.isAvailable();

      if (!isAvailable) {
        showErrorText(
          "Biometric authentication is not available on this device",
        );
        return;
      }

      final List<BiometricType> availableBiometrics =
          await _biometricService.getAvailableBiometrics();

      if (availableBiometrics.isEmpty) {
        showErrorText(
          "No biometric authentication methods are enrolled on this device",
        );
        return;
      }

      showLoading("Setting up biometric authentication");
      final bool authenticated = await _biometricService.authenticate(
        type: BiometricAuthType.setup,
      );

      if (authenticated) {
        // Get current user data to store
        final User? currentUser = FirebaseAuth.instance.currentUser;
        if (currentUser != null) {
          // Store user credentials for biometric login securely
          await _storeBiometricCredentials(currentUser, userPassword);

          // Enable biometric for both login and transactions
          await _biometricService.enableBiometricLogin();
          await _biometricService.enableBiometricTransaction();

          // Mark that biometric setup was shown
          await KeyValueStorage.instance
              .write(UserPrefs.biometricSetupShown, true);

          showLoading("Fetching data...");
          await _initializeGlobalData();

          // Sync HomeProvider with GlobalProvider
          await _syncHomeProvider();

          showText("Biometric authentication enabled successfully!");
        }

        cancelLoading();
        await _navigateToDashboard();
      } else {
        showErrorText("Biometric authentication cancelled.");
        cancelLoading();
      }
    } catch (e) {
      cancelLoading();
      showError(e);
    }
  }

  Future<void> _storeBiometricCredentials(User user, String? password) async {
    try {
      if (password == null) {
        // If no password provided, you might want to prompt the user
        // or use a different approach
        throw Exception("Password is required for biometric setup");
      }

      // Store credentials securely using the SecureStorageHelper
      await _biometricService.storeBiometricCredentials(
        email: user.email!,
        password: password,
        displayName: user.displayName,
      );

      print("Biometric credentials stored securely");
    } catch (e) {
      print("Error storing biometric credentials: $e");
      rethrow;
    }
  }

  // Method to setup biometric with current login credentials
  Future<void> setupBiometricWithCredentials({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      final bool isAvailable = await _biometricService.isAvailable();

      if (!isAvailable) {
        showErrorText(
          "Biometric authentication is not available on this device",
        );
        return;
      }

      final List<BiometricType> availableBiometrics =
          await _biometricService.getAvailableBiometrics();

      if (availableBiometrics.isEmpty) {
        showErrorText(
          "No biometric authentication methods are enrolled on this device",
        );
        return;
      }

      showLoading("Setting up biometric authentication");
      final bool authenticated = await _biometricService.authenticate(
        type: BiometricAuthType.setup,
      );

      if (authenticated) {
        // Store user credentials securely
        await _biometricService.storeBiometricCredentials(
          email: email,
          password: password,
          displayName: displayName,
        );

        // Enable biometric for both login and transactions
        await _biometricService.enableBiometricLogin();
        await _biometricService.enableBiometricTransaction();

        // Mark that biometric setup was shown
        await KeyValueStorage.instance
            .write(UserPrefs.biometricSetupShown, true);
        showLoading("Fetching data...");
        await _initializeGlobalData();

        // Sync HomeProvider with GlobalProvider
        await _syncHomeProvider();
        showText("Biometric authentication enabled successfully!");
        await _navigateToDashboard();
      } else {
        showErrorText("Biometric authentication failed. Please try again.");
      }
    } catch (e) {
      showError(e);
    }
  }

  Future<void> onSkipBiometric() async {
    try {
      // Mark that biometric setup was shown but skipped
      await KeyValueStorage.instance.write(UserPrefs.biometricSetupShown, true);

      showLoading("Fetching data...");
      await _initializeGlobalData();

      // Sync HomeProvider with GlobalProvider
      await _syncHomeProvider();

      // var profileRes = await _ref.read(apiServiceProvider).getProfile();
      // _ref.read(homeProvider).userProfile = profileRes;

      // if (profileRes.accountType == "Business") {
      //   showLoading("Fetching your business profile");
      //   var businessRes =
      //       await _ref.read(apiServiceProvider).getBusinessProfile();
      //   _ref.read(homeProvider).businessProfile = businessRes;
      // }

      // var walletRes = await _ref.read(apiServiceProvider).getWallet();
      // _ref.read(homeProvider).wallet = walletRes;

      // Step 4: Refresh homeProvider and navigate
      // var _ = _ref.refresh(homeProvider);
      await Future.delayed(const Duration(milliseconds: 1500));
      await _navigateToDashboard();
    } catch (e, st) {
      cancelLoading();
      print("Skip biometric error: $e");
      print("StackTrace: $st");
      showError(e);
    }
  }

  // Initialize all required GlobalProvider endpoints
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

  Future<void> _navigateToDashboard() async {
    await wait(350);
    unawaited(
      navigator.pushNamedAndRemoveUntil(
        DashboardScreen.routeName,
        (_) => false,
      ),
    );

    Future.delayed(Duration.zero, () {
      _ref.read(dashboardProvider).init();
    });
  }
}
