import "dart:async";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../reuseable/utils/state_and_lgas.dart";
import "../../../../reuseable/utils/wait.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/business_profile/create_business_profile_request.dart";
import "../../../../services/api/models/business_profile/get_business_profile_response.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../home/home/providers/home_provider.dart";
import "../../../home/wallet_transaction_history/provider/wallet_transaction_provider.dart";
import "../../../more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../../next_of_kin_info/views/next_of_kin_info_screen.dart";

final businessDetailsProvider = ChangeNotifierProvider(
  (ref) => BusinessDetailsProvider(
    ref.read(apiServiceProvider),
    ref,
  ),
);

class BusinessDetailsProvider extends ChangeNotifier {
  final ApiService _service;
  // ignore: unused_field
  final Ref _ref;
  BusinessDetailsProvider(this._service, this._ref);

  final formKey = GlobalKey<FormState>();
  bool shouldUpdate = false;

  final businessNameCtrl = TextEditingController();
  final positionInOrgCtrl = TextEditingController();
  final shareInOrgCtrl = TextEditingController();
  final rcNumberCtrl = TextEditingController();
  final establishmentCtrl = TextEditingController();
  final businessAddressCtrl = TextEditingController();
  final countryCtrl = TextEditingController(text: "Nigeria");
  final numberOfOutletsCtrl = TextEditingController();
  final totalEmployeesCtrl = TextEditingController();
  final monthlySalesCtrl = TextEditingController();
  final monthlyExpensesCtrl = TextEditingController();
  final tinCtrl = TextEditingController();
  final mamertCtrl = TextEditingController();
  final whenDidYouMoveCtrl = TextEditingController();

  String? businessType;
  String? businessState;
  String? businessCity;
  String? ownedOrRented;
  String? salesMethod;
  String? industryType;
  String? businessDuration;

  bool? isWomenLed;
  bool? isShariaCom;
  bool? isRegistered;

  DateTime? pickedEstablishmentDate;
  DateTime? pickedWhenDidYouMoveDate;

  List<String> businessCities = [];

  List<String> get businessStates {
    return statesAndLgas.map<String>((obj) => obj["state"]! as String).toList();
  }

  void onBusinessTypeChanged(String? value) {
    if (value == null) return;
    businessType = value;
    notifyListeners();
  }

  void updateBusinessCities() {
    if (businessState == null) {
      businessCities = [];
      return;
    }
    var obj = statesAndLgas
        .firstWhere((obj) => (obj["state"]! as String) == businessState);
    businessCities = obj["lgas"]! as List<String>;
  }

  void onBusinessStateChanged(String? value) {
    if (value == null) return;
    businessState = value;
    businessCity = null;
    notifyListeners();
    updateBusinessCities();
    notifyListeners();
  }

  void onBusinessCityChanged(String? value) {
    if (value == null) return;
    businessCity = value;
    notifyListeners();
  }

  void onOwnedOrRentedChanged(String? value) {
    if (value == null) return;
    ownedOrRented = value;
    notifyListeners();
  }

  void onSalesMethodChanged(String? value) {
    if (value == null) return;
    salesMethod = value;
    notifyListeners();
  }

  void onIndustryTypeChanged(String? value) {
    if (value == null) return;
    industryType = value;
    notifyListeners();
  }

  void onBusinessDurationChanged(String? value) {
    if (value == null) return;
    businessDuration = value;
    notifyListeners();
  }

  void onisWomenLedChanged(bool? value) {
    if (value == null) return;
    isWomenLed = value;
    notifyListeners();
  }

  void onIsShariaComChanged(bool? value) {
    if (value == null) return;
    isShariaCom = value;
    notifyListeners();
  }

  void onIsRegisteredChanged(bool? value) {
    if (value == null) return;
    isRegistered = value;
    notifyListeners();
  }

  Future<void> onEstablishmentDateTapped() async {
    pickedEstablishmentDate = await showDatePicker(
      initialDatePickerMode: DatePickerMode.year,
      context: navigator.context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      currentDate: pickedEstablishmentDate,
    );
    if (pickedEstablishmentDate != null) {
      establishmentCtrl.text = pickedEstablishmentDate!.formatDateForUser;
    }
  }

  Future<void> onWhenDidYouMoveTapped() async {
    pickedWhenDidYouMoveDate = await showDatePicker(
      initialDatePickerMode: DatePickerMode.year,
      context: navigator.context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      currentDate: pickedWhenDidYouMoveDate,
    );
    if (pickedWhenDidYouMoveDate != null) {
      whenDidYouMoveCtrl.text = pickedWhenDidYouMoveDate!.formatDateForUser;
    }
  }

  Future<void> onBusinessSaveAndContinue() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return showErrorText("All fields are require");

    if (isWomenLed == null) {
      return showErrorText("Select your answer if this business is women led");
    }
    if (isShariaCom == null) {
      return showErrorText(
        "Select your answer if this business is part of Sharia com",
      );
    }
    if (isRegistered == null) {
      return showErrorText(
        "Select your answer if this business has been registered",
      );
    }

    try {
      showLoading("Creating Business Profile");
      await _service.createBusinessProfile(
        CreateBusinessProfileRequest(
          businessType: businessType!,
          businessName: businessNameCtrl.text.trim(),
          positionInOrg: positionInOrgCtrl.text.trim(),
          shareInOrg: shareInOrgCtrl.text.trim(),
          rcNum: rcNumberCtrl.text.trim(),
          establishmentDate: pickedEstablishmentDate!.formatDateForServer,
          businessAddress: businessAddressCtrl.text.trim(),
          country: countryCtrl.text.trim(),
          state: businessState!,
          city: businessCity!,
          ownedOrRented: ownedOrRented!,
          noOfOutlets: int.parse(numberOfOutletsCtrl.text.trim()),
          totalEmployees: int.parse(totalEmployeesCtrl.text.trim()),
          salesMethod: salesMethod!,
          industry: industryType!,
          monthlySales: monthlySalesCtrl.text.trim(),
          monthlyExpenses: monthlyExpensesCtrl.text.trim(),
          businessDuration: businessDuration!,
          womenLed: isWomenLed!,
          shariaCom: isShariaCom!,
          tin: tinCtrl.text.trim(),
          registered: isRegistered!,
          mamert: mamertCtrl.text.trim(),
          whenDidYouMoveToThisBusinessLocation:
              pickedWhenDidYouMoveDate!.formatDateForServer,
        ),
      );
      if (shouldUpdate) {
        await _ref.read(globalProvider.notifier).getLoanDetails();
        showText("Business details updated successfully");
        return navigator.pop();
      }
      // Load profile and wallet data
      showLoading("Loading account data...");
      // unawaited(
      //   navigator.pushNamedAndRemoveUntil(
      //     SetTransactionPinScreen.routeName,
      //     (_) => false,
      //   ),
      // );
      // Check next of kin details
      final profileRes = await _service.getProfile();
      final walletRes = await _service.getWallet();

      final home = _ref.read(homeProvider);

      await wait(350); // Consistent with NextOfKinInfoProvider

      // Update HomeProvider with profile and wallet
      home.userProfile = profileRes;
      home.wallet = walletRes;

      // Update business profile in HomeProvider
      final businessRes = await _service.getBusinessProfile();
      if (businessRes.id != null) {
        home.businessProfile = businessRes;
      }
      try {
        final loanRes = await _service.getLoanDetails();
        if (loanRes?.nextOfKinDetails == null) {
          cancelLoading();
          return unawaited(
            navigator.pushNamed(NextOfKinInfoScreen.routeName),
          );
        }
      } catch (e) {
        cancelLoading();
        showError(e);
        return;
      }

      // Check transaction PIN and local storage
      try {
        showLoading("Checking transaction PIN...");
        final pinRes = await _service.checkTransactionPin();
        final hasNoPin = pinRes.error || !(pinRes.data.hasPin ?? false);

        final localPin = await SecureStorageHelper.instance.getTransactionPin();

        cancelLoading();

        if (hasNoPin) {
          // No PIN on server — user needs to create one
          return unawaited(
            navigator.pushNamed(
              SetTransactionPinScreen.routeName,
              arguments: false,
            ),
          );
        }

        // Server has a PIN. If we don't have it locally, route to the 'verify/import' flow.
        if (localPin == null) {
          return unawaited(
            navigator.pushNamed(
              SetTransactionPinScreen.routeName,
              arguments: true,
            ),
          );
        }

        // Both server and local PIN present — initialize data and proceed to dashboard
        await _initializeGlobalData();

        // Sync HomeProvider with GlobalProvider
        await _syncHomeProvider(businessRes);

        return unawaited(
          navigator.pushNamedAndRemoveUntil(
            DashboardScreen.routeName,
            (_) => false,
          ),
        );
      } catch (e) {
        cancelLoading();
        debugPrint("Pin check failed after business profile creation: $e");
        // Conservative fallback: ask user to create PIN
        return unawaited(
          navigator.pushNamed(
            SetTransactionPinScreen.routeName,
            arguments: false,
          ),
        );
      }
    } catch (e) {
      cancelLoading();
      showError(e);
    }
  }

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

  Future<void> _syncHomeProvider(GetBusinessProfileResponse businessRes) async {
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
        debugPrint("Attempt $attempt: Error fetching profile details: $e");
        if (attempt == 3) {
          debugPrint("Final attempt failed, skipping profile update.");
        }
        await wait(200);
      }
    }

    // Set businessProfile
    if (home.userProfile?.accountType == "Business" && businessRes.id != null) {
      home.businessProfile = businessRes;
    }

    // Set wallet
    for (int attempt = 1; attempt <= 3; attempt++) {
      try {
        final walletRes = await _ref.read(apiServiceProvider).getWallet();
        if (walletRes.error) {
          throw Exception(
            "We couldn't get your wallet. Please contact support@tradelenda.com for assistance",
          );
        }
        home.wallet = walletRes;
        break;
      } catch (e) {
        debugPrint("Attempt $attempt: Error fetching wallet: $e");
        if (attempt == 3) {
          debugPrint("Final attempt failed, skipping wallet update.");
        }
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
        debugPrint("Attempt $attempt: Error fetching loan statistics: $e");
        if (attempt == 3) {
          debugPrint("Final attempt failed, skipping loan statistics update.");
        }
        await wait(200);
      }
    }
  }
}

//       unawaited(
//         navigator.pushNamedAndRemoveUntil(
//           NextOfKinInfoScreen.routeName,
//           (_) => false,
//         ),
//       );
//     } catch (e) {
//       showError(e);
//     }
//   }
// }
