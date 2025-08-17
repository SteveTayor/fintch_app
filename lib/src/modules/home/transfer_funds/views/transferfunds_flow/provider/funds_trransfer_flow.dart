import "dart:async";
import "dart:convert";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:shared_preferences/shared_preferences.dart";

import "../../../../../../configs/route_config.dart";
import "../../../../../../reuseable/components/loading/show_loading.dart";
import "../../../../../../reuseable/providers/global_provider.dart";
import "../../../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../../../reuseable/utils/show_error.dart";
import "../../../../../../services/api/api_service.dart";
import "../../../../../../services/api/models/profile/get_beneficiaries_response.dart";
import "../../../../../../services/api/models/transfer/get_beneficiary_account_response.dart";
import "../../../providers/transfer_funds_provider.dart";
import "../../transfer_funds_screen.dart";

final transferFlowProvider = ChangeNotifierProvider(
  (ref) => TransferFlowProvider(
    ref,
    ref.read(apiServiceProvider),
  ),
);

class TransferFlowProvider extends ChangeNotifier {
  final Ref _ref;
  final ApiService _service;
  final NavigatorState navigator =
      Navigator.of(navigatorKey.currentState!.context);

  TransferFlowProvider(this._ref, this._service) {
    loadSavedBeneficiaries(); // ← this ensures data is loaded right away
    clearRecentBeneficiaries();
    // _loadBeneficiariesFromPrefs();
  }

  final TextEditingController accountNumberCtrl = TextEditingController();

  /// Current step in the transfer flow (0-4)
  int currentStep = 0;

  /// Search controller for filtering banks
  final searchCtrl = TextEditingController();
  bool _isAccountExpanded = false;

  /// Current tab index (0 = Recent, 1 = Beneficiaries)
  int currentTab = 0;

  // Getters
  bool get isAccountExpanded => _isAccountExpanded;

  /// Selected account for transfer
  BeneficiaryAccount? selectedAccount;

  /// Selected bank for transfer
  String? selectedBank;
  String? selectedBankCode;
  String? selectedBankLogo;

  /// Account number entered by user
  String? accountNumber;

  /// Beneficiary account details from API
  BeneficiaryAccount? beneficiaryAccount;

  /// Loading state for account name resolution
  bool loadingAccountName = false;

  /// Flag to track if flow has been initialized
  bool isInitialized = false;

  /// Locally cached recent and saved beneficiaries
  final List<BeneficiaryAccount> _recentBeneficiaries = [];
  final List<BeneficiaryAccount> _savedBeneficiaries = [];
  final Map<String, DateTime> transactionTimestamps = {};

  final Map<String, Map<String, dynamic>> transferAccountDetails = {};

  /// Flag to determine if transfer is intra-bank
  bool get isIntraBank =>
      selectedBank == null ||
      selectedBank!.isEmpty ||
      selectedBankCode == "999999";
  // ||
  // selectedBank!.toLowerCase().contains("vfd");

  /// Get filtered banks based on search
  List<String> get filteredBanks {
    var globalProviderInstance = _ref.read(globalProvider);
    var banksAsyncValue = globalProviderInstance.banks;

    if (!banksAsyncValue.hasValue) {
      return [];
    }

    var bankNames = banksAsyncValue.value!.map((bank) => bank.name).toList();

    if (searchCtrl.text.isEmpty) {
      return bankNames;
    }

    return bankNames
        .where(
          (bank) => bank.toLowerCase().contains(searchCtrl.text.toLowerCase()),
        )
        .toList();
  }

  /// Get filtered bank logos based on search
  List<String> get filteredBanksLogo {
    var globalProviderInstance = _ref.read(globalProvider);
    var banksAsyncValue = globalProviderInstance.banks;

    if (!banksAsyncValue.hasValue) {
      return [];
    }

    var bankLogos = banksAsyncValue.value!.map((bank) => bank.logo).toList();

    if (searchCtrl.text.isEmpty) {
      return bankLogos;
    }

    return bankLogos
        .where(
          (bank) => bank.toLowerCase().contains(searchCtrl.text.toLowerCase()),
        )
        .toList();
  }

  /// Get recent beneficiaries (cached locally)
  List<BeneficiaryAccount> get recentBeneficiaries => _recentBeneficiaries;

  /// Get saved beneficiaries (fetched from API)
  List<BeneficiaryAccount> get savedBeneficiaries => _savedBeneficiaries;

  /// Navigate to next step
  void nextStep() {
    if (currentStep < 4) {
      currentStep++;
      searchCtrl.clear();
      notifyListeners();
    }
  }

  /// Navigate to previous step
  void previousStep() {
    if (currentStep > 0) {
      currentStep--;
      searchCtrl.clear();
      notifyListeners();
    }
  }

  /// Switch between Recent and Beneficiaries tabs
  void switchTab(int tabIndex) {
    currentTab = tabIndex;
    notifyListeners();
  }

  /// Handle account selection from dropdown
  void selectAccountFromDropdown(String accountNumber) {
    this.accountNumber = accountNumber;
    _isAccountExpanded = false;
    nextStep();
    notifyListeners();
  }

  /// Toggle account expansion
  void toggleAccountExpansion() {
    _isAccountExpanded = !_isAccountExpanded;
    notifyListeners();
  }

  /// Handle manual account number entry
  void handleAccountNumberEntry(String number) {
    accountNumber = number;
    if (number.length == 10) {
      nextStep();
    }
  }

  /// Handle bank selection
  void selectBank(String bank) {
    selectedBank = bank;
    var banksValue = _ref.read(globalProvider).banks.value!;
    var bankObj = banksValue.firstWhere((b) => b.name == bank,
        orElse: () => banksValue.first);
    selectedBankCode = bankObj.code;
    selectedBankLogo = bankObj.logo;
    log("Selected bank: $bank, Bank code: $selectedBankCode"); // Debug log
    notifyListeners();
  }

  /// Filter banks based on search query
  void onBankChanged(String query) {
    searchCtrl.text = query;
    log("Filtering banks with query: ${searchCtrl.text}, filteredBanks length: ${filteredBanks.length}");
    notifyListeners();
  }

  /// Clear recent beneficiaries
  // void clearRecentBeneficiaries() {
  //   _recentBeneficiaries.clear();
  //   transactionTimestamps.clear();
  //   saveBeneficiariesToPrefs();
  //   notifyListeners();
  // }

  /// Handle account number submission
  void submitAccountNumber(String number) {
    handleAccountNumberEntry(number);
  }

  // Add near other helpers in the class
  String _findCompositeKeyForAccount(String acctNumber) {
    // find any stored key that starts with "{acctNumber}_"
    try {
      final candidate = transferAccountDetails.keys
          .firstWhere((k) => k.startsWith("${acctNumber}_"));
      return candidate;
    } catch (e) {
      // fallback to acctNumber_ (keeps previous behaviour)
      return "${acctNumber}_";
    }
  }

  /// Fetch beneficiary details using getSingleBeneficiary for saved beneficiaries
  /// and fall back to getBeneficiaryAccount for others
  Future<void> getBeneficiaryDetails() async {
    try {
      var transferProvider = _ref.read(transferFundsProvider.notifier);
      showLoading('fetching account details');
      loadingAccountName = true;
      notifyListeners();

      transferProvider.accountNameCtrl.text = "";
      print("This is the bankcode: $selectedBankCode");
      print("This is the account number: $accountNumber");
      print("This is the transfer type: ${isIntraBank ? 'intra' : 'inter'}");
      print("This is the bank name: $selectedBank");
      String? originalBankCode = selectedBankCode;
      String transferType = isIntraBank ? "intra" : "inter";
      String? originalBankName = selectedBank;

      // If reloading from recent, use cached bankCode and transferType
      // String compositeKey =
      //     "${accountNumber}_${beneficiaryAccount?.bank ?? ""}";
      // if (transferAccountDetails.containsKey(compositeKey)) {
      //   originalBankCode = transferAccountDetails[compositeKey]!['bankCode'];
      //   transferType = transferAccountDetails[compositeKey]!['transferType'];
      //   originalBankName = transferAccountDetails[compositeKey]!['bank'];
      // }
      // determine effective account number (prefer explicit ctrl if filled)
      final acct = accountNumberCtrl.text.trim().isNotEmpty
          ? accountNumberCtrl.text.trim()
          : (accountNumber ?? "");
      final compositeKey = _findCompositeKeyForAccount(acct);

      log("Looking for transfer details with compositeKey: $compositeKey");

// prefer details from transferAccountDetails if present
      final cachedDetails = transferAccountDetails[compositeKey];
      if (cachedDetails != null) {
        originalBankCode =
            cachedDetails['bankCode'] as String? ?? originalBankCode;
        transferType = cachedDetails['transferType'] as String? ?? transferType;
        originalBankName = originalBankName ?? ""; // keep existing if set
        log("Found cached transferDetails for $compositeKey: $cachedDetails");
      } else {
        log("No cached transferDetails for $compositeKey, using selected/original values");
      }
      selectedBankCode = originalBankCode;
      selectedBank = originalBankName ?? selectedBank;
      if (isIntraBank &&
          (originalBankCode == null || originalBankCode != "999999")) {
        originalBankCode = "999999"; // Ensure intra-bank uses VFD code
      }
      if (isIntraBank) {
        try {
          // Try fetching from saved beneficiaries first
          // final response = await _service.getSingleBeneficiary(
          //   accountNumber: accountNumberCtrl.text.trim().isNotEmpty
          //       ? accountNumberCtrl.text.trim()
          //       : accountNumber!,
          // );
          // beneficiaryAccount = response.toBeneficiaryAccount();
          // transferProvider.accountNameCtrl.text = beneficiaryAccount!.name;
          // transferProvider.bankCtrl.text = beneficiaryAccount!.bank;
          // transferProvider.beneficiaryAccount = beneficiaryAccount;
          // transferProvider.transferIsIntra = true;

          print(
              "We are using this one: ${accountNumberCtrl.text.trim().isNotEmpty ? accountNumberCtrl.text.trim() : accountNumber!}");
          final res = await _service.getBeneficiaryAccount(
            accountNumber: accountNumberCtrl.text.trim().isNotEmpty
                ? accountNumberCtrl.text.trim()
                : accountNumber!,
            // bankCode: "",
            // transferType: "inter",
            bankCode: originalBankCode ?? "",
            transferType: transferType,
          );
          if (res.data == null) {
            throw TradeLendaException("We couldn't find that account");
          }
          beneficiaryAccount = res.data;
          transferProvider.accountNameCtrl.text = res.data!.name;
          transferProvider.bankCtrl.text = originalBankName ?? res.data!.bank;
          transferProvider.beneficiaryAccount = res.data;
          transferProvider.transferIsIntra = false;
        } catch (e) {
          // Fallback to getBeneficiaryAccount
          print(
              "Wait!!!!!!! We are using this one: ${accountNumberCtrl.text.trim().isNotEmpty ? accountNumberCtrl.text.trim() : accountNumber!}");

          final res = await _service.getBeneficiaryAccount(
            accountNumber: accountNumberCtrl.text.trim().isNotEmpty
                ? accountNumberCtrl.text.trim()
                : accountNumber!,
            // bankCode: selectedBankCode!,
            // transferType: isIntraBank ? "intra" : "inter",
            bankCode: originalBankCode ?? "",
            transferType: transferType,
          );
          if (res.data == null) {
            throw TradeLendaException("We couldn't find that account");
          }
          beneficiaryAccount = res.data;
          transferProvider.accountNameCtrl.text = res.data!.name;
          transferProvider.bankCtrl.text = originalBankName ?? res.data!.bank;
          transferProvider.beneficiaryAccount = res.data;
          transferProvider.transferIsIntra = false;
        }
      } else {
        // For inter-bank transfers
        print(
            "No!!!!!!! We are using this one: ${accountNumberCtrl.text.trim().isNotEmpty ? accountNumberCtrl.text.trim() : accountNumber!}");
        if (selectedBank != null &&
            selectedBank!.toLowerCase().contains("vfd")) {
          selectedBankCode = "";
        }
        final res = await _service.getBeneficiaryAccount(
          accountNumber: accountNumberCtrl.text.trim().isNotEmpty
              ? accountNumberCtrl.text.trim()
              : accountNumber!,
          // bankCode: selectedBankCode!,
          // transferType: isIntraBank ? "intra" : "inter",
          bankCode: originalBankCode ?? "",
          transferType: transferType,
        );
        if (res.data == null) {
          throw TradeLendaException("We couldn't find that account");
        }
        beneficiaryAccount = res.data;
        transferProvider.accountNameCtrl.text = res.data!.name;
        transferProvider.bankCtrl.text = originalBankName ?? res.data!.bank;
        transferProvider.beneficiaryAccount = res.data;
        transferProvider.transferIsIntra = false;
      }

      _cacheBeneficiary(beneficiaryAccount!, isWalletTransfer: isIntraBank);
      accountNumberCtrl.clear();
      loadingAccountName = false;
      cancelLoading();
      navigateToTransferScreen();
    } catch (e, s) {
      showError(e);
      cancelLoading();
      loadingAccountName = false;
      log("getBeneficiaryDetails error: $e", stackTrace: s);
      notifyListeners();
    }
  }

  /// Navigate to final transfer screen
  void navigateToTransferScreen() {
    var transferProvider = _ref.read(transferFundsProvider.notifier);

    if (accountNumber != null) {
      transferProvider.accountNumberCtrl.text = accountNumber!;
    }

    if (selectedBank != null && !isIntraBank) {
      transferProvider.bankCtrl.text = selectedBank!;
      transferProvider.bankCode = selectedBankCode;
      transferProvider.transferIsIntra = false;
    } else {
      transferProvider.bankCtrl.text = beneficiaryAccount?.bank ?? "VFD";
      transferProvider.transferIsIntra = true;
    }

    if (beneficiaryAccount != null) {
      transferProvider.accountNameCtrl.text = beneficiaryAccount!.name;
      transferProvider.beneficiaryAccount = beneficiaryAccount;
    }

    transferProvider.saveBeneficiary = false;
    navigator.pushNamed(TransferFundsScreen.routeName);
  }

  /// Reset the flow
  void resetFlow() {
    currentStep = 0;
    selectedAccount = null;
    selectedBank = null;
    selectedBankCode = null;
    selectedBankLogo = null;
    accountNumber = null;
    beneficiaryAccount = null;
    loadingAccountName = false;
    searchCtrl.clear();
    accountNumberCtrl.clear();
    notifyListeners();
  }

  /// Fetch wallet balance
  Future<void> fetchWalletBalance() async {
    try {
      final walletBalance = _ref.read(globalProvider).walletBalance;
      if (walletBalance.value == null) return;
      final accountNumber = walletBalance.value!.accountNo;
      // var res = await _service.getSenderAccount(accountNumber);
      // _ref.read(transferFundsProvider.notifier). = res.data;
    } catch (e, s) {
      log("fetchWalletBalance error: $e", stackTrace: s);
    }
  }

  /// Cache a beneficiary as a recent account
  void _cacheBeneficiary(BeneficiaryAccount beneficiary,
      {required bool isWalletTransfer}) {
    final now = DateTime.now();
    final twentyFourHoursAgo = now.subtract(const Duration(hours: 24));
    // final accountKey = beneficiary.account.number;
    final accountKey =
        "${beneficiary.account.number}_${beneficiary.bank}"; // Composite key

    // Filter out expired beneficiaries
    // _recentBeneficiaries.removeWhere((acc) =>
    //     // transactionTimestamps[acc.account.number] != null &&
    //     // transactionTimestamps[acc.account.number]!
    //     //     .isBefore(twentyFourHoursAgo),
    //     transferAccountDetails[acc.account.number] != null &&
    //     transferAccountDetails[acc.account.number]!['timestamp'] != null &&
    //     DateTime.parse(transferAccountDetails[acc.account.number]!['timestamp'])
    //         .isBefore(twentyFourHoursAgo));

    // // _recentBeneficiaries.removeWhere((acc) => acc.account.number == accountKey);
    // _recentBeneficiaries.removeWhere(
    //     (acc) => "${acc.account.number}_${acc.bank}" == accountKey);
    // _recentBeneficiaries.insert(0, beneficiary);
    // if (_recentBeneficiaries.length > 5) _recentBeneficiaries.removeLast();
// CHANGE: Use composite key and transferAccountDetails for expiration check
    _recentBeneficiaries.removeWhere((acc) =>
        transferAccountDetails["${acc.account.number}_${acc.bank}"] != null &&
        transferAccountDetails["${acc.account.number}_${acc.bank}"]![
                'timestamp'] !=
            null &&
        DateTime.parse(transferAccountDetails[
                "${acc.account.number}_${acc.bank}"]!['timestamp'])
            .isBefore(twentyFourHoursAgo));
    _recentBeneficiaries.removeWhere(
        (acc) => "${acc.account.number}_${acc.bank}" == accountKey);
    _recentBeneficiaries.insert(0, beneficiary);
    if (_recentBeneficiaries.length > 5) _recentBeneficiaries.removeLast();

    // CHANGE: Use transferAccountDetails with correct context
    transferAccountDetails[accountKey] = {
      'bankCode': selectedBankCode ?? "",
      'transferType': isWalletTransfer ? "intra" : "inter",
      'timestamp': now.toIso8601String(),
    };
    // Update timestamp
    // transactionTimestamps[accountKey] = now;
    // transferAccountDetails[accountKey] = {
    //   'bankCode': selectedBankCode,
    //   'transferType': isWalletTransfer ? "intra" : "inter",
    //   'timestamp': now.toIso8601String(),
    // };

    saveBeneficiariesToPrefs();
    notifyListeners();
  }

  /// Save or update a beneficiary as saved
  Future<void> saveBeneficiary(BeneficiaryAccount beneficiary) async {
    _savedBeneficiaries
        .removeWhere((acc) => acc.account.number == beneficiary.account.number);
    _savedBeneficiaries.insert(0, beneficiary);
    if (_savedBeneficiaries.length > 10) {
      _savedBeneficiaries.removeLast();
    }
    await saveBeneficiariesToPrefs();
    await loadSavedBeneficiaries();
    notifyListeners();
  }

  /// Initialize flow and load beneficiaries
  Future<void> initializeFlow() async {
    await loadSavedBeneficiaries(); // Fetch saved beneficiaries from API
    await _loadBeneficiariesFromPrefs();
    notifyListeners();
  }

  /// Save beneficiaries to SharedPreferences
  Future<void> saveBeneficiariesToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final recentData = _recentBeneficiaries.map((b) {
      // final accountKey = b.account.number;
      final accountKey = "${b.account.number}_${b.bank}";
      // return {
      //   "account": b.toJson(),
      //   "bankCode": selectedBankCode, // ✅ save bankCode
      //   "transferType": isIntraBank ? "intra" : "inter", // ✅ save type
      //   "timestamp": transactionTimestamps[accountKey]?.toIso8601String(),
      // };
      return {
        "account": b.toJson(),
        "bankCode": transferAccountDetails[accountKey]?['bankCode'] ?? "",
        "transferType":
            transferAccountDetails[accountKey]?['transferType'] ?? "inter",
        "timestamp": transferAccountDetails[accountKey]?['timestamp'],
      };
    }).toList();
    print("Saving to prefs - recentData: $recentData");
    // final savedData = _savedBeneficiaries.map((b) => b.toJson()).toList();
    await prefs.setString("recent_beneficiaries", jsonEncode(recentData));
    // await prefs.setString("saved_beneficiaries", jsonEncode(savedData));
  }

  Future<void> clearRecentBeneficiaries() async {
    _recentBeneficiaries.clear();
    transactionTimestamps.clear();

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("recent_beneficiaries");

    notifyListeners();
  }

  /// Load beneficiaries from SharedPreferences
  Future<void> _loadBeneficiariesFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final recentJson =
        jsonDecode(prefs.getString("recent_beneficiaries") ?? "[]") as List;
    // final savedJson =
    //     jsonDecode(prefs.getString("saved_beneficiaries") ?? "[]") as List;
    _recentBeneficiaries.clear();
    // _savedBeneficiaries.clear();
    // transactionTimestamps.clear();
    transferAccountDetails.clear();

    _recentBeneficiaries.addAll(recentJson.map((item) {
      // final account = BeneficiaryAccount.fromJson(item["account"]);
      // final timestamp =
      //     item["timestamp"] != null ? DateTime.parse(item["timestamp"]) : null;
      // if (timestamp != null) {
      //   transactionTimestamps[account.account.number] = timestamp;
      // }
      final account = BeneficiaryAccount.fromJson(item["account"]);
      final bankCode = item["bankCode"] as String? ?? "";
      final transferType = item["transferType"] as String? ?? "inter";
      final timestamp = item["timestamp"] as String?;
      transferAccountDetails["${account.account.number}_${account.bank}"] = {
        'bankCode': bankCode,
        'transferType': transferType,
        'timestamp': timestamp,
      };
      return account;
    }).toList());

    // _savedBeneficiaries.addAll(
    //     savedJson.map((item) => BeneficiaryAccount.fromJson(item)).toList());

    // Apply 24-hour limit on recent beneficiaries
    final now = DateTime.now();
    final twentyFourHoursAgo = now.subtract(const Duration(hours: 24));
    final toRemove = _recentBeneficiaries.where((acc) {
      final details =
          transferAccountDetails["${acc.account.number}_${acc.bank}"];
      return details != null &&
          details['timestamp'] != null &&
          DateTime.parse(details['timestamp']).isBefore(twentyFourHoursAgo);
      // return transactionTimestamps[acc.account.number] != null &&
      //   transactionTimestamps[acc.account.number]!
      //       .isBefore(twentyFourHoursAgo);
    }).toList();
    for (var acc in toRemove) {
      _recentBeneficiaries.remove(acc);
      // transferAccountDetails.remove(acc.account.number);
      transferAccountDetails.remove("${acc.account.number}_${acc.bank}");
    }
    await saveBeneficiariesToPrefs();
  }

  Future<void> loadSavedBeneficiaries() async {
    try {
      // Fetch intra-bank beneficiaries
      final intraResponse = await _service.getAllBeneficiaries(type: "intra");
      log("Intra-bank Beneficiaries Response: $intraResponse");

      // Fetch inter-bank beneficiaries
      final interResponse = await _service.getAllBeneficiaries(type: "inter");
      log("Inter-bank Beneficiaries Response: $interResponse");

      // Clear existing saved beneficiaries
      _savedBeneficiaries.clear();

      // Combine intra and inter beneficiaries, avoiding duplicates
      final allBeneficiaries = <String, BeneficiaryAccount>{};

      // Add intra-bank beneficiaries
      for (var beneficiary
          in intraResponse.map((e) => e.toBeneficiaryAccount())) {
        allBeneficiaries[beneficiary.account.number] = beneficiary;
      }

      // Add inter-bank beneficiaries, overwriting duplicates
      for (var beneficiary
          in interResponse.map((e) => e.toBeneficiaryAccount())) {
        allBeneficiaries[beneficiary.account.number] = beneficiary;
      }

      // Convert map values to list and add to _savedBeneficiaries
      _savedBeneficiaries.addAll(allBeneficiaries.values);

      log("Combined Saved Beneficiaries: $_savedBeneficiaries");

      // Optionally, sort beneficiaries by name
      _savedBeneficiaries.sort((a, b) => a.name.compareTo(b.name));

      // Save to SharedPreferences
      await saveBeneficiariesToPrefs();
      notifyListeners();
    } catch (e, s) {
      log("loadSavedBeneficiaries error: $e", stackTrace: s);
      showError(e);
      // Load from cache as fallback
      await _loadBeneficiariesFromPrefs();
      notifyListeners();
    }
  }

  /// Get bank logo URL from bank name
  String? getBankLogoFromName(String bankName) {
    var globalProviderInstance = _ref.read(globalProvider);
    var banksAsyncValue = globalProviderInstance.banks;

    if (!banksAsyncValue.hasValue) {
      log("Banks not available yet");
      return null;
    }

    try {
      var bank = banksAsyncValue.value!.firstWhere(
        (bank) =>
            bank.name.toLowerCase().trim() == bankName.toLowerCase().trim(),
        orElse: () => banksAsyncValue.value!.first,
      );
      log("Found logo for bank $bankName: ${bank.logo}");
      return bank.logo;
    } catch (e) {
      log("Error getting bank logo: $e");
      return null;
    }
  }

  @override
  void dispose() {
    searchCtrl.dispose();
    accountNumberCtrl.dispose();
    super.dispose();
  }
}
