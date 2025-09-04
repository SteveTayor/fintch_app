import "dart:async";
import "dart:developer";

import "package:firebase_auth/firebase_auth.dart";
import "package:firebase_messaging/firebase_messaging.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/wait.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../home/home/providers/home_provider.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../../../profiles/account_type/views/account_type_screen.dart";
import "../../../profiles/business_details/views/business_details_screen.dart";
import "../../biometrci/provider/biometric_service.dart";

final biometricLoginProvider = ChangeNotifierProvider(
  (ref) => BiometricLoginProvider(ref.read(apiServiceProvider), ref),
);

class BiometricLoginProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;

  BiometricLoginProvider(this._service, this._ref);

  GetBusinessProfileResponse? businessRes;

  // Get user display name from stored data
  Future<String> getUserDisplayName() async {
    try {
      final String? storedName =
          await _ref.read(biometricServiceProvider).getBiometricDisplayName();
      if (storedName != null && storedName.isNotEmpty) {
        return storedName;
      }

      // Fallback to extracting from email
      final String? storedEmail =
          await _ref.read(biometricServiceProvider).getBiometricEmail();
      if (storedEmail != null) {
        // Extract name from email (basic approach)
        final String username = storedEmail.split("@").first;
        return username
            .replaceAll(".", " ")
            .split(" ")
            .map(
              (word) => word.isNotEmpty
                  ? word[0].toUpperCase() + word.substring(1).toLowerCase()
                  : word,
            )
            .join(" ");
      }

      return "User";
    } catch (e) {
      return "User";
    }
  }

  // Check if biometric login is available
  static bool isBiometricLoginAvailable(Ref ref) {
    return ref.read(biometricServiceProvider).isBiometricLoginEnabled;
  }

  // Check if biometric credentials are stored
  static Future<bool> hasBiometricCredentials(Ref ref) async {
    return ref.read(biometricServiceProvider).hasBiometricCredentials();
  }

  Future<void> onBiometricLogin() async {
    try {
      showLoading("Authenticating with biometric");

      final biometricService = _ref.read(biometricServiceProvider);

      // Check if credentials are available
      final bool hasCredentials =
          await biometricService.hasBiometricCredentials();
      if (!hasCredentials) {
        showErrorText(
          "No biometric credentials found. Please set up biometric authentication first.",
        );
        cancelLoading();
        return;
      }

      final bool authenticated = await biometricService.authenticate(
        type: BiometricAuthType.login,
      );

      if (!authenticated) {
        showErrorText("Biometric authentication failed");
        cancelLoading();
        return;
      }

      // Get stored credentials securely
      final Map<String, String?> credentials =
          await biometricService.getBiometricCredentials();
      final String? storedEmail = credentials["email"];
      final String? storedPassword = credentials["password"];

      if (storedEmail == null || storedPassword == null) {
        showErrorText(
          "Biometric credentials are incomplete. Please set up biometric authentication again.",
        );
        cancelLoading();
        return;
      }

      // Perform the same login flow as regular login but with stored credentials
      await _performLoginWithStoredCredentials(storedEmail, storedPassword);
    } catch (e) {
      log("Biometric login error: $e");
      showErrorText(
        "Biometric login failed. Please try again or use regular login.",
      );
      cancelLoading();
    }
  }

  // Login with stored credentials (same as regular login flow)
  Future<void> _performLoginWithStoredCredentials(
    String email,
    String password,
  ) async {
    try {
      // login with firebase using stored credentials
      showLoading("Logging in");
      await FirebaseService.instance.login(email: email, password: password);
      await wait(350);
      final user = FirebaseAuth.instance.currentUser;
      // if (user != null && user.emailVerified) {
      //   final fcmToken = await FirebaseMessaging.instance.getToken();
      //   if (fcmToken != null) {
      //     await _service.saveFcmToken(fcmToken);
      //   }
      // }
      // get user profile
      showLoading("Fetching your profile");
      var profileRes = await _service.getProfile();
      if (profileRes.id == null) {
        return unawaited(
          navigator.pushNamedAndRemoveUntil(
            AccountTypeScreen.routeName,
            (_) => false,
          ),
        );
      }
      var provider = _ref.read(homeProvider);
      provider.userProfile = profileRes;
      // fetch FCM token silently (AFTER profile)
      try {
        if (user != null && user.emailVerified) {
          final fcmToken = await FirebaseMessaging.instance.getToken();
          if (fcmToken != null) {
            await _service.saveFcmToken(fcmToken);
          }
        }
      } catch (fcmError, fcmSt) {
        debugPrint("FCM token error (silently ignored): $fcmError");
        debugPrint("StackTrace: $fcmSt");
        //  fail silently
      }
      // get business profile
      if (profileRes.accountType == "Business") {
        showLoading("Fetching your business profile");
        businessRes = await _service.getBusinessProfile();
        if (businessRes!.id == null) {
          return unawaited(
            navigator.pushNamedAndRemoveUntil(
              BusinessDetailsScreen.routeName,
              (_) => false,
            ),
          );
        }
      }

      // check if user has pin
      showLoading("Almost done...");
      var pinRes = await _service.checkTransactionPin();
      if (!pinRes.data.hasPin) {
        return unawaited(
          navigator.pushNamedAndRemoveUntil(
            SetTransactionPinScreen.routeName,
            (_) => false,
          ),
        );
      }

      // get wallet balances
      showLoading("Getting your wallet");
      var walletRes = await _service.getWallet();
      if (walletRes.error) {
        cancelLoading();
        showErrorText("Wallet is not yet available");
        // throw TradeLendaException(
        //   "We couldn't get your wallet. "
        //   "Please contact support@tradelenda.com for assistance",
        // );
      }

      var _ = _ref.refresh(homeProvider);
      await wait(350);
      if (profileRes.accountType == "Business") {
        _ref.read(homeProvider).businessProfile = businessRes!;
      }
      _ref.read(homeProvider).userProfile = profileRes;
      _ref.read(homeProvider).wallet = walletRes;

      // go to dashboard
      unawaited(
        navigator.pushNamedAndRemoveUntil(
          DashboardScreen.routeName,
          (_) => false,
        ),
      );
      // Future.delayed(Duration.zero, () {
      //   _ref.read(dashboardProvider).init();
      // });
    } catch (e, st) {
      cancelLoading();
      print("Biometric login error: $e");
      print("StackTrace: $st");
      final msg = e.toString();
      if (msg.contains("Too many requests") ||
          msg.contains("ThrottlerException:")) {
        showError("Too many requests.");
        return;
      }
      // Handle specific errors
      if (msg.contains("user-not-found") ||
          msg.contains("wrong-password") ||
          msg.contains("invalid-credential")) {
        debugPrint(
          "Stored credentials are invalid. Please login manually and set up biometric authentication again.",
        );
        // Clear invalid credentials
        await _ref.read(biometricServiceProvider).clearBiometricData();
        return;
      } else {
        showError(e);
      }
    }
  }

  // Method to handle biometric authentication for transactions
  Future<bool> authenticateForTransaction() async {
    try {
      final biometricService = _ref.read(biometricServiceProvider);

      if (!biometricService.isBiometricTransactionEnabled) {
        return false;
      }

      return await biometricService.authenticate(
        type: BiometricAuthType.transaction,
      );
    } catch (e) {
      log("Transaction biometric authentication error: $e");
      return false;
    }
  }

  // Method to disable biometric login
  Future<void> disableBiometricLogin() async {
    try {
      await _ref.read(biometricServiceProvider).disableBiometricLogin();
      showText("Biometric login disabled successfully");
    } catch (e) {
      showError(e);
    }
  }
}
