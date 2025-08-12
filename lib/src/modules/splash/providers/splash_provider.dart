import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../configs/prefs/user_prefs.dart";
import "../../../configs/route_config.dart";
import "../../../reuseable/providers/global_provider.dart";
import "../../../reuseable/utils/wait.dart";
import "../../../services/storage/key_value_storage.dart";
import "../../../services/storage/secure_storage_helper.dart";
import "../../authentication/login/providers/biometric_login_provider.dart";
import "../../authentication/login/views/components/biometric_login_screen.dart";
import "../../onboarding/views/onboarding_screen.dart";

final splashProvider = Provider((ref) => SplashProvider(ref));

class SplashProvider {
  final Ref _ref;
  SplashProvider(this._ref);

  Future<void> goToNextPage() async {
    final bool isBiometricEnabled =
        BiometricLoginProvider.isBiometricLoginAvailable(_ref);

    final canUseBiometric =
        await SecureStorageHelper.instance.canUseBiometricLogin();
    final isEnabled =
        KeyValueStorage.instance.read(UserPrefs.biometricLoginEnabled) ?? false;
    unawaited(wait(100, _ref.read(globalProvider.notifier).getBanks));
    await wait(2500);

    if (canUseBiometric && isBiometricEnabled) {
      // WidgetsBinding.instance.addPostFrameCallback((_) {
      unawaited(
        navigator.pushReplacementNamed(
          BiometricLoginScreen.routeName,
        ),
      );
      // });
    } else {
      unawaited(
        navigator.pushReplacementNamed(
          OnboardingScreen.routeName,
        ),
      );
    }
  }
}
