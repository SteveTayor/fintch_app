import "dart:convert";

import "package:crypto/crypto.dart";
import "package:encrypt/encrypt.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:flutter/material.dart" show debugPrint;
import "package:flutter_secure_storage/flutter_secure_storage.dart";
import "package:shared_preferences/shared_preferences.dart";

import "../../configs/app_constants.dart";

import 'package:package_info_plus/package_info_plus.dart';

class SecureStorageHelper {
  SecureStorageHelper._();
  static final SecureStorageHelper instance = SecureStorageHelper._();
  factory SecureStorageHelper() => instance;

  static const FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  // Key for encrypting sensitive data
  static const String _encryptionKeyAlias = "biometric_encryption_key";
  static const String _biometricPasswordKey = "biometric_password_encrypted";
  static const String _biometricSaltKey = "biometric_salt";
  static const String _pinKey = "biometric_pin_secure";
  static const String _pinUserKey = "transacation_pin_user_id";
  static const String _appVersionCodeKey = "app_version_code";

  Future<void> setAppVersionCode(int versionCode) async {
    await _secureStorage.write(
      key: _appVersionCodeKey,
      value: versionCode.toString(),
    );
  }

  Future<int?> getAppVersionCode() async {
    final value = await _secureStorage.read(key: _appVersionCodeKey);
    return int.tryParse(value ?? '');
  }

  // Future<void> clearAllOnVersionChange() async {
  //   final currentVersion = int.tryParse(AppConstants.appBuildNumber) ?? 0;
  //   final storedVersion = await getAppVersionCode();

  //   if (storedVersion == null || storedVersion < currentVersion) {
  //     await clearBiometricData(); // clears PIN, encryption, biometric info
  //     // await _secureStorage.deleteAll(); // in case anything else exists

  //     // Clear local prefs for recent beneficiaries
  //     final prefs = await SharedPreferences.getInstance();
  //     await prefs.remove("recent_beneficiaries");
  //     await setAppVersionCode(currentVersion);
  //   }
  // }
  Future<void> clearAll() async {
    await _secureStorage.deleteAll();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<void> clearAllOnVersionChange() async {
    final pkg = await PackageInfo.fromPlatform();
    final currentVersion = int.tryParse(pkg.buildNumber) ?? 0;
    final storedVersion = await getAppVersionCode();

    debugPrint('Version-check: stored=$storedVersion current=$currentVersion');

    if (storedVersion == null || storedVersion < currentVersion) {
      // await clearBiometricData();
      // await SecureStorageHelper.instance.clearAll();
      // final prefs = await SharedPreferences.getInstance();
      // await prefs.remove("recent_beneficiaries");

      // Nuke everything
      await clearAll();

      // Re-save the new version so it doesn't repeat
      await setAppVersionCode(currentVersion);

      debugPrint('Cleared biometric data for version change');
    }
  }

  // Store transaction pin (encrypted)
  Future<void> storeTransactionPin(String pin) async {
    try {
      final userId = FirebaseAuth.instance.currentUser?.uid;
      if (userId == null) {
        throw Exception("User not authenticated. Cannot store PIN.");
      }

      final keyString = await _getOrCreateEncryptionKey();
      final salt = await _getSalt();
      final key = Key.fromBase64(keyString);
      final iv = IV.fromBase64(salt);
      final encrypter = Encrypter(AES(key));
      final encrypted = encrypter.encrypt(pin, iv: iv);

      // Store both encrypted pin and current user ID
      await _secureStorage.write(key: _pinKey, value: encrypted.base64);
      await _secureStorage.write(key: _pinUserKey, value: userId);
    } catch (e) {
      throw Exception("Failed to store transaction pin: $e");
    }
  }

  Future<bool> isTransactionPinOwnedByCurrentUser() async {
    final currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (currentUserId == null) return false;

    final storedUserId = await _secureStorage.read(key: _pinUserKey);
    return storedUserId == currentUserId;
  }

  Future<void> clearTransactionPin() async {
    await _secureStorage.delete(key: _pinKey);
    await _secureStorage.delete(key: _pinUserKey);
  }

  Future<String?> getTransactionPin() async {
    try {
      final encryptedPin = await _secureStorage.read(key: _pinKey);
      debugPrint("Retrieved encrypted PIN: $encryptedPin");
      if (encryptedPin == null) {
        debugPrint("No PIN found in secure storage for key: $_pinKey");
        return null;
      }
      final keyString = await _getOrCreateEncryptionKey();
      final salt = await _getSalt();
      // debugPrint("Encryption Key for decryption: $keyString");
      // debugPrint("Salt for decryption: $salt");
      final key = Key.fromBase64(keyString);
      final iv = IV.fromBase64(salt);
      final encrypter = Encrypter(AES(key));
      final encrypted = Encrypted.fromBase64(encryptedPin);
      final decryptedPin = encrypter.decrypt(encrypted, iv: iv);
      // debugPrint("Decrypted PIN: $decryptedPin");
      return encrypter.decrypt(encrypted, iv: iv);
    } catch (e) {
      throw Exception("Failed to retrieve transaction pin: $e");
    }
  }

  /// Generate or retrieve encryption key
  Future<String> _getOrCreateEncryptionKey() async {
    String? existingKey = await _secureStorage.read(key: _encryptionKeyAlias);
    if (existingKey != null) {
      return existingKey;
    }

    // Generate new 32-byte key
    final key = Key.fromSecureRandom(32);
    final keyString = key.base64;
    await _secureStorage.write(key: _encryptionKeyAlias, value: keyString);
    return keyString;
  }

  /// Generate a random salt for additional security
  Future<String> _generateSalt() async {
    final salt = Key.fromSecureRandom(16);
    await _secureStorage.write(key: _biometricSaltKey, value: salt.base64);
    return salt.base64;
  }

  /// Get stored salt or generate new one
  Future<String> _getSalt() async {
    String? salt = await _secureStorage.read(key: _biometricSaltKey);
    if (salt != null) {
      return salt;
    }
    return _generateSalt();
  }

  /// Encrypt password with additional layer of security
  Future<void> storeBiometricPassword(String password) async {
    try {
      // Get encryption key and salt
      final keyString = await _getOrCreateEncryptionKey();
      final salt = await _getSalt();

      // Create encrypter
      final key = Key.fromBase64(keyString);
      final iv = IV.fromBase64(salt);
      final encrypter = Encrypter(AES(key));

      // Encrypt password
      final encrypted = encrypter.encrypt(password, iv: iv);

      // Store encrypted password
      await _secureStorage.write(
        key: _biometricPasswordKey,
        value: encrypted.base64,
      );
    } catch (e) {
      throw Exception("Failed to store biometric password: $e");
    }
  }

  /// Decrypt and retrieve password
  Future<String?> getBiometricPassword() async {
    try {
      // Get encrypted password
      final encryptedPassword =
          await _secureStorage.read(key: _biometricPasswordKey);
      if (encryptedPassword == null) {
        return null;
      }

      // Get decryption key and salt
      final keyString = await _getOrCreateEncryptionKey();
      final salt = await _getSalt();

      // Create decrypter
      final key = Key.fromBase64(keyString);
      final iv = IV.fromBase64(salt);
      final encrypter = Encrypter(AES(key));

      // Decrypt password
      final encrypted = Encrypted.fromBase64(encryptedPassword);
      final decrypted = encrypter.decrypt(encrypted, iv: iv);

      return decrypted;
    } catch (e) {
      throw Exception("Failed to retrieve biometric password: $e");
    }
  }

  /// Store other biometric data securely
  Future<void> storeBiometricEmail(String email) async {
    await _secureStorage.write(key: "biometric_email_secure", value: email);
  }

  Future<String?> getBiometricEmail() async {
    return _secureStorage.read(key: "biometric_email_secure");
  }

  Future<void> storeBiometricDisplayName(String displayName) async {
    await _secureStorage.write(
      key: "biometric_display_name_secure",
      value: displayName,
    );
  }

  Future<String?> getBiometricDisplayName() async {
    return _secureStorage.read(key: "biometric_display_name_secure");
  }

  /// Clear all biometric data

  Future<void> clearBiometricData() async {
    await _secureStorage.delete(key: _biometricPasswordKey);
    await _secureStorage.delete(key: "biometric_email_secure");
    await _secureStorage.delete(key: "biometric_display_name_secure");
    await _secureStorage.delete(key: _encryptionKeyAlias);
    await _secureStorage.delete(key: _biometricSaltKey);
    await _secureStorage.delete(key: _pinKey);
    await clearTransactionPin();
    // Clear local prefs for recent beneficiaries
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("recent_beneficiaries");
    // ❗ this was missing
  }

  Future<void> clearUserAuthData() async {
    await _secureStorage.delete(key: _biometricPasswordKey);
    await _secureStorage.delete(key: "biometric_email_secure");
    await _secureStorage.delete(key: "biometric_display_name_secure");
    await _secureStorage.delete(key: _pinKey);
    await _secureStorage.delete(key: _pinUserKey);
    // Keep _encryptionKeyAlias and _biometricSaltKey here
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("recent_beneficiaries");
  }

  /// Check if biometric credentials are stored
  Future<bool> hasBiometricCredentials() async {
    final password = await _secureStorage.read(key: _biometricPasswordKey);
    final email = await _secureStorage.read(key: "biometric_email_secure");
    return password != null && email != null;
  }

  /// Store user credentials securely (alternative approach using keychain/keystore directly)
  Future<void> storeUserCredentials({
    required String email,
    required String password,
    String? displayName,
  }) async {
    try {
      // Store email
      await storeBiometricEmail(email);

      // Store encrypted password
      await storeBiometricPassword(password);

      // Store display name if provided
      if (displayName != null) {
        await storeBiometricDisplayName(displayName);
      }
    } catch (e) {
      throw Exception("Failed to store user credentials: $e");
    }
  }

  /// Retrieve user credentials
  Future<Map<String, String?>> getUserCredentials() async {
    try {
      final email = await getBiometricEmail();
      final password = await getBiometricPassword();
      final displayName = await getBiometricDisplayName();

      return {
        "email": email,
        "password": password,
        "displayName": displayName,
      };
    } catch (e) {
      throw Exception("Failed to retrieve user credentials: $e");
    }
  }

  /// Additional security: Hash password before storing (one-way)
  /// Use this only if you don't need to retrieve the actual password
  String hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  /// Verify hashed password
  bool verifyHashedPassword(String password, String hashedPassword) {
    final hashedInput = hashPassword(password);
    return hashedInput == hashedPassword;
  }

  Future<bool> canUseBiometricLogin() async {
    final email = await getBiometricEmail();
    final password = await getBiometricPassword();
    final encryptionKey = await _secureStorage.read(key: _encryptionKeyAlias);
    final salt = await _secureStorage.read(key: _biometricSaltKey);
    final pin = await getTransactionPin();
    // final isPinOwner = await isTransactionPinOwnedByCurrentUser();
    debugPrint("Biometric Check - Email: $email");
    debugPrint(
        "Biometric Check - Password: ${password != null ? 'exists' : null}");
    debugPrint(
        "Biometric Check - Encryption Key: ${encryptionKey != null ? 'exists' : null}");
    debugPrint("Biometric Check - Salt: ${salt != null ? 'exists' : null}");
    debugPrint("Biometric Check - Pin: ${pin != null ? 'exists' : null}");
    // debugPrint("Biometric Check - Is Pin Owner: $isPinOwner");

    // if (!isPinOwner) {
    //   debugPrint("Clearing transaction pin because isPinOwner is false");
    //   // await clearTransactionPin();
    //   return false; // Don't allow biometric login in this case
    // }

    return email != null &&
        password != null &&
        encryptionKey != null &&
        salt != null &&
        pin != null &&
        email.isNotEmpty &&
        password.isNotEmpty &&
        salt.isNotEmpty &&
        pin.isNotEmpty;
  }
}
