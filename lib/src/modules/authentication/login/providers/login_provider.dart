import "dart:async";

import "package:dio/dio.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/prefs/user_prefs.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/wait.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/api/models/profile/get_profile_response.dart";
import "../../../../services/firebase/firebase_service.dart";
import "../../../../services/storage/key_value_storage.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../home/home/providers/home_provider.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../../../profiles/account_type/views/account_type_screen.dart";
import "../../../profiles/business_details/views/business_details_screen.dart";
import "../../../profiles/bvn_validation/views/bvn_validation_screen.dart";
import "../../../profiles/identity_verification/views/identity_verification_screen.dart";
import "../../../profiles/next_of_kin_info/views/next_of_kin_info_screen.dart";
import "../../biometrci/provider/biometric_service.dart";
import "../../forgot_password/views/forgot_password_screen.dart";
import "../../sign_up/views/sign_up_screen.dart";
import "../../verify_account/views/verify_account_screen.dart";

final loginProvider = ChangeNotifierProvider.autoDispose<LoginProvider>(
  (ref) => LoginProvider(ref.read(apiServiceProvider), ref),
);

class LoginProvider extends ChangeNotifier {
  final ApiService _service;
  final Ref _ref;
  LoginProvider(this._service, this._ref) {
    rememberMe = KeyValueStorage.instance.read(UserPrefs.rememberMe) ?? false;
    if (rememberMe) {
      emailCtrl.text = KeyValueStorage.instance.read(UserPrefs.email) ?? "";
    }
    // SecureStorageHelper.instance.clearAllOnVersionChange();
    // Add listeners to text controllers
    emailCtrl.addListener(_onTextChanged);
    passwordCtrl.addListener(_onTextChanged);
  }

  final formKey = GlobalKey<FormState>();

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();
  // final passwordCtrl = TextEditingController(text: "Password!3");

  bool rememberMe = false;
  // Listener callback to notify UI of changes
  void _onTextChanged() {
    notifyListeners();
  }

  String get _email => emailCtrl.text.trim();
  String get _password => passwordCtrl.text.trim();

  bool get isEnabled {
    return _email.isNotEmpty && _password.isNotEmpty;
  }

  GetBusinessProfileResponse? businessRes;

  void onForgotPassword() {
    navigator.pushNamed(ForgotPasswordScreen.routeName);
  }

  void onSignUp() {
    navigator.pushNamed(SignUpScreen.routeName);
  }

  void onRememberMeChanged(bool? value) {
    if (value == null) return;
    rememberMe = value;
    notifyListeners();
    KeyValueStorage.instance.write(UserPrefs.rememberMe, value);
  }

  Future<void> onLogin() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;
    await SecureStorageHelper.instance.clearAllOnVersionChange();

    try {
      // Step 1: Firebase login
      try {
        showLoading("Logging in");
        await FirebaseService.instance
            .login(email: _email, password: _password);
        final user = FirebaseAuth.instance.currentUser;
        await user?.reload(); // important: refresh the user instance
        await wait(350);
        if (!user!.emailVerified) {
          try {
            showLoading("Sending OTP...");
            var uuid = user.uid;
            final otpRes = await _service.sendOtp(
              email: _email,
              phoneNumber: user.phoneNumber ?? "",
              firstName: user.displayName?.split(" ").first ?? "",
              uuid: uuid ?? "",
            );

            if (otpRes.error) {
              throw TradeLendaException(
                  "OTP sending failed. Please try again.");
            }

            cancelLoading();

            return unawaited(
              navigator.pushNamed(VerifyAccountScreen.routeName),
            );
          } catch (e) {
            cancelLoading();
            showError("OTP sending failed");
            return; // ✅ CRITICAL: Stop the flow
          }
        }
      } catch (e) {
        cancelLoading();
        debugPrint("Firebase login failed: $e");
        showError(e.toString());
        return; // ✅ CRITICAL: Stop the flow
      }

      // Step 2: Store biometric credentials
      try {
        final biometricService = _ref.read(biometricServiceProvider);
        final storedEmail =
            await SecureStorageHelper.instance.getBiometricEmail();
        if (storedEmail != null && storedEmail != _email) {
          // switching account: clear old and store new
          await SecureStorageHelper.instance.clearBiometricData();
          await SecureStorageHelper.instance.storeUserCredentials(
            email: _email,
            password: _password,
            displayName: FirebaseAuth.instance.currentUser?.displayName,
          );
        } else if (storedEmail == null) {
          // first time biometric setup
          await SecureStorageHelper.instance.storeUserCredentials(
            email: _email,
            password: _password,
            displayName: FirebaseAuth.instance.currentUser?.displayName,
          );
        }

        // final biometricService = _ref.read(biometricServiceProvider);
        // final hasCredentials = await biometricService.hasBiometricCredentials();
        // if (!hasCredentials) {
        //   await SecureStorageHelper.instance.storeUserCredentials(
        //     email: _email,
        //     password: _password,
        //     displayName: FirebaseAuth.instance.currentUser?.displayName,
        //   );
        // }

        if (rememberMe) {
          unawaited(KeyValueStorage.instance.write(UserPrefs.email, _email));
        }
      } catch (e) {
        cancelLoading();
        debugPrint("Biometric setup error: $e");
      }

      var provider = _ref.read(homeProvider);
      // Step 3: Get user profile
      GetProfileResponse? profileRes;
      try {
        showLoading("Fetching your profile");
        profileRes = await _service.getProfile();

        if (profileRes.bvn == null || profileRes.bvn!.isEmpty) {
          return unawaited(navigator.pushNamed(BvnValidationScreen.routeName));
        }

        if (profileRes.id == null) {
          return unawaited(navigator.pushNamed(PhotoCaptureScreen.routeName));
          // return unawaited(navigator.pushNamed(AccountTypeScreen.routeName));
        }

        provider.userProfile = profileRes;
      } catch (e) {
        cancelLoading();
        // rethrow;
        showError(e);
        return;
      }

      // Step 4: Get business profile
      GetBusinessProfileResponse? businessRes;
      try {
        if (profileRes.accountType == "Business") {
          showLoading("Fetching your business profile");
          businessRes = await _service.getBusinessProfile();
          if (businessRes.id == null) {
            return unawaited(
              navigator.pushNamed(BusinessDetailsScreen.routeName),
            );
          }
        }
      } catch (e) {
        cancelLoading();
        showError(e);
        // rethrow;
        return;
      }

      try {
        // Step 5: Get next of kin profile
        var res = await _service.getLoanDetails();
        if (res?.nextOfKinDetails == null) {
          return unawaited(navigator.pushNamed(NextOfKinInfoScreen.routeName));
        }
      } catch (e) {
        cancelLoading();
        showError(e);
        // rethrow;
        return;
      }

      // Step 5: Check transaction PIN from server
      try {
        showLoading("Checking transaction PIN...");
        try {
          final pinRes = await _service.checkTransactionPin();
          final hasNoPin = pinRes.error || !(pinRes.data.hasPin ?? false);

          if (hasNoPin) {
            cancelLoading();
            return unawaited(
              navigator.pushNamed(
                SetTransactionPinScreen.routeName,
                arguments: false,
              ),
            );
          }
        } on DioException catch (e) {
          final message =
              e.response?.data?['message']?.toString().toLowerCase() ?? "";

          if (e.response?.statusCode == 500 &&
              message.contains("unable to check pin")) {
            cancelLoading();
            return unawaited(
              navigator.pushNamed(
                SetTransactionPinScreen.routeName,
                arguments: false,
              ),
            );
          }

          cancelLoading();
          return;
        } catch (e) {
          cancelLoading();
          return unawaited(
            navigator.pushNamed(
              SetTransactionPinScreen.routeName,
              arguments: false,
            ),
          );
        }
      } catch (e) {
        cancelLoading();
        // rethrow;
        showError(e);
        return;
      }

      // Step 6: Check if local PIN is stored
      try {
        final localPin = await SecureStorageHelper.instance.getTransactionPin();
        if (localPin == null) {
          showLoading("Getting your wallet");
          var walletRes = await _service.getWallet();
          if (walletRes.error) {
            throw TradeLendaException(
              "We couldn't get your wallet. "
              "Please contact support@tradelenda.com for assistance",
            );
          }

          var _ = _ref.refresh(homeProvider);
          await wait(350);
          if (profileRes.accountType == "Business") {
            _ref.read(homeProvider).businessProfile = businessRes!;
          }
          _ref.read(homeProvider).userProfile = profileRes;
          _ref.read(homeProvider).wallet = walletRes;

          return unawaited(
            navigator.pushNamed(
              SetTransactionPinScreen.routeName,
              arguments: true,
            ),
          );
        }
      } catch (e) {
        cancelLoading();
        // rethrow;
        showError(e);
        return;
      }

      // Step 7: Get wallet again
      try {
        showLoading("Getting your wallet");
        var walletRes = await _service.getWallet();
        if (walletRes.error) {
          throw TradeLendaException(
            "We couldn't get your wallet. "
            "Please contact support@tradelenda.com for assistance",
          );
        }

        var _ = _ref.refresh(homeProvider);
        await wait(350);
        if (profileRes.accountType == "Business") {
          _ref.read(homeProvider).businessProfile = businessRes!;
        }
        _ref.read(homeProvider).userProfile = profileRes;
        _ref.read(homeProvider).wallet = walletRes;

        // unawaited(navigator.pushReplacementNamed(DashboardScreen.routeName));
        unawaited(
          navigator.pushNamedAndRemoveUntil(
            DashboardScreen.routeName,
            (_) => false,
          ),
        );

        // Future.delayed(Duration.zero, () {
        //   _ref.read(dashboardProvider).init();
        // });
      } catch (e) {
        cancelLoading();
        // rethrow;
        showError(e);
        return;
      }
    } catch (e, st) {
      cancelLoading();
      final message = e.toString();

      if (message.contains("Too many requests") ||
          message.contains("ThrottlerException:")) {
        showError("Too many requests.");
        return;
      } else {
        print("Login error: $e");
        print("StackTrace: $st");
        return;
        // showError(e);
      }
    }

    //   try {
    //     // login with firebase
    //     showLoading("Logging in");
    //     await FirebaseService.instance.login(email: _email, password: _password);
    //     final user = FirebaseAuth.instance.currentUser;
    //     await user?.reload(); // important: refresh the user instance
    //     if (!user!.emailVerified) {
    //       // 🔁 Resend OTP just like signup
    //       showLoading("Sending OTP...");
    //       var uuid = user.uid;
    //       final otpRes = await _service.sendOtp(
    //         email: _email,
    //         phoneNumber: user.phoneNumber ?? "",
    //         firstName: user.displayName?.split(" ").first ?? "",
    //         uuid: uuid ?? "",
    //       );

    //       if (otpRes.error) {
    //         throw TradeLendaException("OTP sending failed. Please try again.");
    //       }

    //       cancelLoading();

    //       // ✅ Redirect to VerifyAccountScreen
    //       return unawaited(
    //         navigator.pushNamed(VerifyAccountScreen.routeName),
    //       );
    //     }

    //     // Check if biometric credentials are stored
    //     final biometricService = _ref.read(biometricServiceProvider);
    //     final hasCredentials = await biometricService.hasBiometricCredentials();
    //     if (!hasCredentials) {
    //       // Store credentials for biometric use (for existing users)
    //       await SecureStorageHelper.instance.storeUserCredentials(
    //         email: _email,
    //         password: _password,
    //         displayName: FirebaseAuth.instance.currentUser?.displayName,
    //       );
    //     }
    //     if (rememberMe) {
    //       unawaited(KeyValueStorage.instance.write(UserPrefs.email, _email));
    //     }

    //     // get user profle
    //     showLoading("Fetching your profile");
    //     var profileRes = await _service.getProfile();
    //     // check if the user has a bvn already, if not, route to the bvn screen
    //     if (profileRes.bvn == null || profileRes.bvn!.isEmpty) {
    //       return unawaited(
    //         navigator.pushNamed(BvnValidationScreen.routeName),
    //       );
    //     }

    //     if (profileRes.id == null) {
    //       return unawaited(navigator.pushNamed(PhotoCaptureScreen.routeName));
    //       // return unawaited(navigator.pushNamed(AccountTypeScreen.routeName));
    //     }

    //     provider.userProfile = profileRes;

    //     // get buisness profile
    //     if (profileRes.accountType == "Business") {
    //       showLoading("Fetching your business profile");
    //       // TODO(Mitchel): you're actually calling the wrong endpoint
    //       businessRes = await _service.getBusinessProfile();
    //       if (businessRes!.id == null) {
    //         return unawaited(
    //           navigator.pushNamed(BusinessDetailsScreen.routeName),
    //         );
    //       }
    //     }

    //     // check if user has pin
    //     showLoading("Checking transaction PIN...");
    //     try {
    //       final pinRes = await _service.checkTransactionPin();

    //       final hasNoPin = pinRes.error || !(pinRes.data.hasPin ?? false);

    //       if (hasNoPin) {
    //         cancelLoading();
    //         return unawaited(navigator.pushNamed(
    //           SetTransactionPinScreen.routeName,
    //           arguments: false,
    //         ));
    //       }
    //     } on DioException catch (e) {
    //       final message =
    //           e.response?.data?['message']?.toString().toLowerCase() ?? "";

    //       if (e.response?.statusCode == 500 &&
    //           message.contains("unable to check pin")) {
    //         cancelLoading();
    //         return unawaited(
    //           navigator.pushNamed(
    //             SetTransactionPinScreen.routeName,
    //             arguments: false,
    //           ),
    //         );
    //       }

    //       // If it’s another kind of error
    //       cancelLoading();
    //       // showError("Failed to check PIN. Please try again.");
    //       return;
    //     } catch (e) {
    //       cancelLoading();
    //       // showError("Unexpected error. Please try again.");
    //       return unawaited(
    //         navigator.pushNamed(
    //           SetTransactionPinScreen.routeName,
    //           arguments: false,
    //         ),
    //       );
    //     }

    //     // Check local PIN
    //     final localPin = await SecureStorageHelper.instance.getTransactionPin();
    //     if (localPin == null) {
    //       showLoading("Getting your wallet");
    //       var walletRes = await _service.getWallet();
    //       if (walletRes.error) {
    //         throw TradeLendaException(
    //           "We couldn't get your wallet. "
    //           "Please contact support@tradelenda.com for assistance",
    //         );
    //       }

    //       var _ = _ref.refresh(homeProvider);
    //       await wait(350);
    //       if (profileRes.accountType == "Business") {
    //         _ref.read(homeProvider).businessProfile = businessRes!;
    //       }
    //       _ref.read(homeProvider).userProfile = profileRes;
    //       _ref.read(homeProvider).wallet = walletRes;

    //       return unawaited(
    //         navigator.pushNamed(
    //           SetTransactionPinScreen.routeName,
    //           arguments: true,
    //         ),
    //       );
    //     }

    //     // get wallet balances
    //     showLoading("Getting your wallet");
    //     var walletRes = await _service.getWallet();
    //     if (walletRes.error) {
    //       throw TradeLendaException(
    //         "We couldn't get your wallet. "
    //         "Please contact support@tradelenda.com for assistance",
    //       );
    //     }

    //     var _ = _ref.refresh(homeProvider);
    //     await wait(350);
    //     if (profileRes.accountType == "Business") {
    //       _ref.read(homeProvider).businessProfile = businessRes!;
    //     }
    //     _ref.read(homeProvider).userProfile = profileRes;
    //     _ref.read(homeProvider).wallet = walletRes;

    //     // go to dashboard
    //     // unawaited(navigator.pushReplacementNamed(DashboardScreen.routeName));
    //     unawaited(
    //       navigator.pushNamedAndRemoveUntil(
    //         DashboardScreen.routeName,
    //         (_) => false,
    //       ),
    //     );
    //   } catch (e, st) {
    //     cancelLoading();
    //     print("Login error: $e");
    //     print("StackTrace: $st");
    //     showError(e);
    //   }
  }

  // Dispose controllers to prevent memory leaks
  @override
  void dispose() {
    emailCtrl.removeListener(_onTextChanged);
    passwordCtrl.removeListener(_onTextChanged);
    emailCtrl.dispose();
    passwordCtrl.dispose();
    super.dispose();
  }
}

// email: bamideleefunnuga@gmail.com
// password: Janewonka@0055
//
