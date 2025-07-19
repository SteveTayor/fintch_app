import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/storage/secure_storage_helper.dart";

final transactionPinProvider =
    ChangeNotifierProvider((ref) => TransactionPinProvider(ref));

class TransactionPinProvider extends ChangeNotifier {
  final Ref _ref;
  TransactionPinProvider(this._ref);

  final TextEditingController oldPinCtrl = TextEditingController();
  final TextEditingController newPinCtrl = TextEditingController();
  final TextEditingController confirmPinCtrl = TextEditingController();

  bool isLoading = false;

  void setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  /// Create a new transaction pin
  Future<void> createTransactionPin(BuildContext context) async {
    final pin = newPinCtrl.text.trim();
    final confirmPin = confirmPinCtrl.text.trim();

    if (pin.isEmpty || confirmPin.isEmpty) {
      showErrorText("Please enter and confirm your new PIN.");
      return;
    }
    if (pin != confirmPin) {
      showErrorText("PINs do not match.");
      return;
    }
    setLoading(true);
    try {
      // Store PIN locally
      await SecureStorageHelper.instance.storeTransactionPin(pin);
      await _ref.read(apiServiceProvider).createTransactionPin(pin);
      showText("Transaction PIN created successfully.");
      Navigator.of(context).pop(true);
    } catch (e) {
      showErrorText(e.toString());
    } finally {
      setLoading(false);
    }
  }

  /// Change existing transaction pin
  Future<void> changeTransactionPin(BuildContext context) async {
    final oldPin = oldPinCtrl.text.trim();
    final newPin = newPinCtrl.text.trim();
    final confirmPin = confirmPinCtrl.text.trim();

    if (oldPin.isEmpty || newPin.isEmpty || confirmPin.isEmpty) {
      showErrorText("Please fill all fields.");
      return;
    }
    if (newPin != confirmPin) {
      showErrorText("New PINs do not match.");
      return;
    }
    setLoading(true);
    try {
      // Store PIN locally
      await SecureStorageHelper.instance.storeTransactionPin(newPin);
      await _ref.read(apiServiceProvider).changeTransactionPin(oldPin, newPin);
      showText("Transaction PIN changed successfully.");
      Navigator.of(context).pop(true);
    } catch (e) {
      showErrorText(e.toString());
    } finally {
      setLoading(false);
    }
  }

  /// Reset transaction pin
  Future<void> resetTransactionPin(BuildContext context) async {
    setLoading(true);
    try {
      await _ref.read(apiServiceProvider).resetTransactionPin();
      showText("Transaction PIN reset successfully. Please set a new PIN.");
      Navigator.of(context).pop(true);
    } catch (e) {
      showErrorText(e.toString());
    } finally {
      setLoading(false);
    }
  }

  /// Clear all controllers
  void clearControllers() {
    oldPinCtrl.clear();
    newPinCtrl.clear();
    confirmPinCtrl.clear();
    notifyListeners();
  }

  @override
  void dispose() {
    oldPinCtrl.dispose();
    newPinCtrl.dispose();
    confirmPinCtrl.dispose();
    super.dispose();
  }
}
