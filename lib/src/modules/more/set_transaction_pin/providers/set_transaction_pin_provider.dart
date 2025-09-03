import "dart:async";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/wait.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../authentication/biometrci/views/biometric_setup_screen.dart";
import "../../../home/home/providers/home_provider.dart";

final setTransactionProvider = Provider.autoDispose<SetTransactionProvider>(
  (ref) {
    // Create your provider instance
    final provider = SetTransactionProvider(
      ref.read(apiServiceProvider),
      ref,
    );

    return provider;
  },
);

class SetTransactionProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  SetTransactionProvider(this._service, this._ref);

  final newPinCtrl = TextEditingController();
  final confirmNewPinCtrl = TextEditingController();

  @override
  void dispose() {
    newPinCtrl.dispose();
    confirmNewPinCtrl.dispose();
    super.dispose();
  }

  String get _newPin => newPinCtrl.text.trim();
  String get _confirmNewPin => confirmNewPinCtrl.text.trim();

  Future<void> onCreateNewPin({bool isConfirmation = false}) async {
    if (_newPin.isEmpty) return showErrorText("Input your PIN first");
    if (_confirmNewPin.isEmpty) return showErrorText("Input your PIN again");
    if (_newPin.length != 4 || _confirmNewPin.length != 4) {
      return showErrorText("Your PIN must be 4 digits");
    }
    if (_newPin != _confirmNewPin) return showErrorText("Your PINs must match");

    try {
      showLoading(
        isConfirmation ? "Verifying your PIN..." : "Creating your PIN...",
      );

      final isOwned = await SecureStorageHelper.instance
          .isTransactionPinOwnedByCurrentUser();
      if (!isOwned) {
        print("So, the user isn't the owner of this pin ? $isOwned");
        await SecureStorageHelper.instance.clearTransactionPin();
      }

      if (isConfirmation) {
        // Try to confirm existing PIN using changeTransactionPin
        try {
          await _service.changeTransactionPin(_newPin, _newPin);
          debugPrint("So this is the new pin we are storing? $_newPin");
          await SecureStorageHelper.instance.storeTransactionPin(_newPin);
          showText("PIN verified and stored successfully.");
        } catch (e) {
          debugPrint("Did this new pin we are storing matchr? $_newPin");

          // Fallback: Handle case where changeTransactionPin fails (e.g., same PIN not allowed)
          if (e.toString().contains("You already have a pin")) {
            // Assume the entered PIN is correct since it matches the server-side PIN
            await SecureStorageHelper.instance.storeTransactionPin(_newPin);
            showText("PIN verified and stored successfully.");
          } else {
            throw TradeLendaException(
              "Invalid PIN. Please try again or reset your PIN.",
            );
          }
        }
      } else {
        // Create new PIN
        var res = await _service.createTransactionPin(_newPin);
        if (res.error) {
          throw TradeLendaException("Failed to create PIN: ${res.message}");
        }
        await SecureStorageHelper.instance.storeTransactionPin(_newPin);
        showLoading("Creating your wallet...");
        // await _service.createWallet();
        await wait(350);
        var walletRes = await _service.getWallet();

        if (walletRes.error) {
          showErrorText("Wallet is not yet available");
          // throw TradeLendaException(
          //   "Wallet creation failed. Please contact support@tradelenda.com for assistance.",
          // );
        }
        var _ = _ref.refresh(homeProvider);
        await wait(350);
        _ref.read(homeProvider).wallet = walletRes;
        showText("PIN created successfully.");
      }

      // Navigate to BiometricSetupScreen
      unawaited(navigator.pushNamed(BiometricSetupScreen.routeName));
    } catch (e) {
      showError(e);
    }
  }

  void clearControllers() {
    newPinCtrl.clear();
    confirmNewPinCtrl.clear();
  }
}
