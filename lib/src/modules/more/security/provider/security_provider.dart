import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../authentication/biometrci/provider/biometric_service.dart";
import "../../../authentication/biometrci/views/biometric_setup_screen.dart";

final walletSettingsProvider = ChangeNotifierProvider(
  (ref) => WalletSettingsProvider(ref),
);

class WalletSettingsProvider extends ChangeNotifier {
  final Ref _ref;
  bool _isBiometricEnabled = false;
  bool _isBiometricAvailable = false;

  WalletSettingsProvider(this._ref) {
    _init();
  }

  bool get isBiometricEnabled => _isBiometricEnabled;
  bool get isBiometricAvailable => _isBiometricAvailable;

  Future<void> _init() async {
    final biometricService = _ref.read(biometricServiceProvider);
    _isBiometricAvailable = await biometricService.isAvailable();
    _isBiometricEnabled = biometricService.isBiometricLoginEnabled ||
        biometricService.isBiometricTransactionEnabled;
    notifyListeners();
  }

  Future<void> toggleBiometric(BuildContext context, bool value) async {
    final biometricService = _ref.read(biometricServiceProvider);

    if (!_isBiometricAvailable) {
      showErrorText("Biometric authentication is not available on this device");
      return;
    }

    if (value) {
      // Check if credentials and pin are stored
      final hasCredentials = await biometricService.hasBiometricCredentials();
      final hasPin =
          await SecureStorageHelper.instance.getTransactionPin() != null;

      if (!hasCredentials || !hasPin) {
        // Route to BiometricSetupScreen if credentials or pin are missing
        await navigator.pushNamed(BiometricSetupScreen.routeName);
        // Refresh state after returning from setup
        await _init();
      } else {
        // Credentials exist, enable biometrics
        final authenticated =
            await biometricService.authenticate(type: BiometricAuthType.setup);
        if (authenticated) {
          await biometricService.enableBiometricLogin();
          await biometricService.enableBiometricTransaction();
          _isBiometricEnabled = true;
          showText("Biometric authentication enabled successfully");
        } else {
          showErrorText("Biometric authentication canceled");
        }
      }
    } else {
      // Disable biometrics
      final authenticated =
          await biometricService.authenticate(type: BiometricAuthType.setup);
      if (authenticated) {
        await biometricService.disableBiometricLogin();
        await biometricService.disableBiometricTransaction();
        _isBiometricEnabled = false;
        showText("Biometric authentication disabled successfully");
      } else {
        showErrorText("Biometric authentication failed. Please try again.");
      }
    }
    notifyListeners();
  }
}
