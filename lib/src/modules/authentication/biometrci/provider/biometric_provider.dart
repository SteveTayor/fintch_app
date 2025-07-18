import "dart:async";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:local_auth/local_auth.dart";
import "package:firebase_auth/firebase_auth.dart";

import "../../../../configs/prefs/user_prefs.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/wait.dart";
import "../../../../services/storage/key_value_storage.dart";
import "../../../dashboard/views/dashboard_screen.dart";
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
    // Mark that biometric setup was shown but skipped
    await KeyValueStorage.instance.write(UserPrefs.biometricSetupShown, true);
    await _navigateToDashboard();
  }

  Future<void> _navigateToDashboard() async {
    await wait(350);
    unawaited(
      navigator.pushNamedAndRemoveUntil(
        DashboardScreen.routeName,
        (_) => false,
      ),
    );
  }
}
