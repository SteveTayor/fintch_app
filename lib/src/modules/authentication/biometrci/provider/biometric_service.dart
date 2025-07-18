import "package:local_auth/local_auth.dart";
import "package:local_auth_android/local_auth_android.dart";
import "package:local_auth_ios/local_auth_ios.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/prefs/user_prefs.dart";
import "../../../../services/storage/key_value_storage.dart";
import "../../../../services/storage/secure_storage_helper.dart";

final biometricServiceProvider = Provider((ref) => BiometricService());

enum BiometricAuthType {
  login,
  transaction,
  setup,
}

class BiometricService {
  final LocalAuthentication _localAuth = LocalAuthentication();

  Future<bool> isAvailable() async {
    try {
      final bool isAvailable = await _localAuth.canCheckBiometrics;
      final bool isDeviceSupported = await _localAuth.isDeviceSupported();
      return isAvailable && isDeviceSupported;
    } catch (e) {
      return false;
    }
  }

  Future<List<BiometricType>> getAvailableBiometrics() async {
    try {
      return await _localAuth.getAvailableBiometrics();
    } catch (e) {
      return [];
    }
  }

  Future<bool> authenticate({
    required BiometricAuthType type,
  }) async {
    try {
      String reason;
      switch (type) {
        case BiometricAuthType.login:
          reason = "Please authenticate to access your account";
          break;
        case BiometricAuthType.transaction:
          reason = "Please authenticate to authorize this transaction";
          break;
        case BiometricAuthType.setup:
          reason = "Please authenticate to enable biometric access";
          break;
      }

      return await _localAuth.authenticate(
        localizedReason: reason,
        authMessages: [
          const AndroidAuthMessages(
            biometricHint: "",
            biometricRequiredTitle: "Verify Fingerprint",
            signInTitle: "Verify Fingerprint",
            cancelButton: "Cancel",
          ),
          const IOSAuthMessages(
            cancelButton: "Cancel",
          ),
        ],
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } catch (e) {
      return false;
    }
  }

  // Check if biometric is enabled for login
  bool get isBiometricLoginEnabled {
    return KeyValueStorage.instance.read(UserPrefs.biometricLoginEnabled) ??
        false;
  }

  // Check if biometric is enabled for transactions
  bool get isBiometricTransactionEnabled {
    return KeyValueStorage.instance
            .read(UserPrefs.biometricTransactionEnabled) ??
        false;
  }

  // Enable biometric for login
  Future<void> enableBiometricLogin() async {
    await KeyValueStorage.instance.write(UserPrefs.biometricLoginEnabled, true);
  }

  // Enable biometric for transactions
  Future<void> enableBiometricTransaction() async {
    await KeyValueStorage.instance
        .write(UserPrefs.biometricTransactionEnabled, true);
  }

  // Disable biometric for login
  Future<void> disableBiometricLogin() async {
    await KeyValueStorage.instance
        .write(UserPrefs.biometricLoginEnabled, false);
    // Also clear stored credentials when disabling
    await SecureStorageHelper.instance.clearBiometricData();
  }

  // Disable biometric for transactions
  Future<void> disableBiometricTransaction() async {
    await KeyValueStorage.instance
        .write(UserPrefs.biometricTransactionEnabled, false);
  }

  // Store biometric credentials securely
  Future<void> storeBiometricCredentials({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      await SecureStorageHelper.instance.storeUserCredentials(
        email: email,
        password: password,
        displayName: displayName,
      );
    } catch (e) {
      throw Exception("Failed to store biometric credentials: $e");
    }
  }

  // Get biometric email
  Future<String?> getBiometricEmail() async {
    try {
      return await SecureStorageHelper.instance.getBiometricEmail();
    } catch (e) {
      return null;
    }
  }

  // Get biometric password
  Future<String?> getBiometricPassword() async {
    try {
      return await SecureStorageHelper.instance.getBiometricPassword();
    } catch (e) {
      return null;
    }
  }

  // Get biometric display name
  Future<String?> getBiometricDisplayName() async {
    try {
      return await SecureStorageHelper.instance.getBiometricDisplayName();
    } catch (e) {
      return null;
    }
  }

  // Check if biometric credentials are available
  Future<bool> hasBiometricCredentials() async {
    try {
      return await SecureStorageHelper.instance.hasBiometricCredentials();
    } catch (e) {
      return false;
    }
  }

  // Get all biometric credentials
  Future<Map<String, String?>> getBiometricCredentials() async {
    try {
      return await SecureStorageHelper.instance.getUserCredentials();
    } catch (e) {
      return {};
    }
  }

  // Clear all biometric data
  Future<void> clearBiometricData() async {
    try {
      await SecureStorageHelper.instance.clearBiometricData();
      await disableBiometricLogin();
      await disableBiometricTransaction();
    } catch (e) {
      throw Exception("Failed to clear biometric data: $e");
    }
  }
}
