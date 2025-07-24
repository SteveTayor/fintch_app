import "dart:async";
import "dart:convert";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:shared_preferences/shared_preferences.dart"; // Add dependency

import "../../../../../../configs/route_config.dart";
import "../../../../../../reuseable/components/loading/show_loading.dart";
import "../../../../../../reuseable/providers/global_provider.dart";
import "../../../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../../../reuseable/utils/show_error.dart";
import "../../../../../../services/api/api_service.dart";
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

  TransferFlowProvider(this._ref, this._service);

  final TextEditingController accountNumberCtrl = TextEditingController();

  /// Current step in the transfer flow (0-4)
  int currentStep = 0;

  /// Search controller for filtering banks
  final searchCtrl = TextEditingController();
  bool _isAccountExpanded = false;
  // String? _selectedMainAccount;

  // Getters
  bool get isAccountExpanded => _isAccountExpanded;
  // String? get selectedMainAccount => _selectedMainAccount;

  // Methods
  void toggleAccountExpansion() {
    _isAccountExpanded = !_isAccountExpanded;
    notifyListeners();
  }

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

  /// Current tab index (0 = Recent, 1 = Beneficiaries)
  int currentTab = 0;

  void switchTab(int tabIndex) {
    currentTab = tabIndex;
    notifyListeners();
  }

  /// Locally cached recent and saved beneficiaries
  final List<BeneficiaryAccount> _recentBeneficiaries = [];
  final List<BeneficiaryAccount> _savedBeneficiaries = [];
  final Map<String, DateTime> transactionTimestamps = {};

  /// Flag to determine if transfer is intra-bank
  bool get isIntraBank => selectedBank == null || selectedBank!.isEmpty;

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

  /// Get filtered banks based on search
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

  /// Get saved beneficiaries (cached locally)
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

  /// Handle account selection from dropdown
  void selectAccountFromDropdown(String accountNumber) {
    // _selectedMainAccount = accountNumber;
    this.accountNumber = accountNumber;
    _isAccountExpanded = false;
    nextStep();
    notifyListeners();
  }

  /// Handle manual account number entry (when user types 10 digits)
  void handleAccountNumberEntry(String number) {
    accountNumber = number;
    if (number.length == 10) {
      nextStep();
      // getBeneficiaryDetails();
    }
  }

  /// Handle bank selection
  void selectBank(String bank) {
    selectedBank = bank;
    var banksValue = _ref.read(globalProvider).banks.value!;
    var bankObj = banksValue.firstWhere((b) => b.name == bank);
    selectedBankCode = bankObj.code;
    selectedBankLogo = bankObj.logo;
    log("Selected bank: $bank, Bank code: $selectedBankCode"); // Debug log
  }

  void onBankChanged(String query) {
    searchCtrl.text = query ?? "";
    log("Filtering banks with query: ${searchCtrl.text}, filteredBanks length: ${filteredBanks.length}");
    notifyListeners(); // Trigger UI rebuild with filtered banks
  }

  void clearRecentBeneficiaries() {
    _recentBeneficiaries.clear();
    saveBeneficiariesToPrefs(); // Update persistent storage
    notifyListeners();
  }

  /// Handle account number submission
  void submitAccountNumber(String number) {
    handleAccountNumberEntry(number);
  }

  /// Fetch beneficiary details using getBeneficiaryAccount
  Future<void> getBeneficiaryDetails() async {
    try {
      var transferProvider = _ref.read(transferFundsProvider.notifier);
      showLoading('fetching account details');
      loadingAccountName = true;
      notifyListeners();

      transferProvider.accountNameCtrl.text = "";

      var res = await _service.getBeneficiaryAccount(
        accountNumber: accountNumberCtrl.text.trim().isNotEmpty
            ? accountNumberCtrl.text.trim()
            : accountNumber!,
        bankCode: isIntraBank ? "" : selectedBankCode!,
        transferType: isIntraBank ? "intra" : "inter",
      );

      if (res.data == null) {
        throw TradeLendaException("We couldn't find that account");
      }

      beneficiaryAccount = res.data;
      _cacheBeneficiary(res.data!, isWalletTransfer: isIntraBank);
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
      transferProvider.transferIsIntra = true;
    }

    if (beneficiaryAccount != null) {
      transferProvider.accountNameCtrl.text = beneficiaryAccount!.name;
      transferProvider.beneficiaryAccount = beneficiaryAccount;
    }

    transferProvider.saveBeneficiary =
        false; // Reset unless set in TransferFundsScreen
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
    final accountKey = beneficiary.account.number; // Use account number as key

    // Filter out transactions older than 24 hours
    _recentBeneficiaries.removeWhere((acc) =>
        transactionTimestamps[acc.account.number] != null &&
        transactionTimestamps[acc.account.number]!
            .isBefore(twentyFourHoursAgo));
    _recentBeneficiaries.removeWhere((acc) => acc.account.number == accountKey);
    _recentBeneficiaries.insert(0, beneficiary);
    if (_recentBeneficiaries.length > 5) _recentBeneficiaries.removeLast();

    // Update timestamp
    transactionTimestamps[accountKey] = now;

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
    notifyListeners();
  }

  /// Initialize flow and load saved beneficiaries
  Future<void> initializeFlow() async {
    await _loadBeneficiariesFromPrefs();
    notifyListeners();
  }

  /// Save beneficiaries to SharedPreferences
  Future<void> saveBeneficiariesToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final recentData = _recentBeneficiaries.map((b) {
      final accountKey = b.account.number;
      return {
        "account": b.toJson(),
        "timestamp": transactionTimestamps[accountKey]?.toIso8601String(),
      };
    }).toList();
    final savedData = _savedBeneficiaries.map((b) => b.toJson()).toList();
    await prefs.setString("recent_beneficiaries", jsonEncode(recentData));
    await prefs.setString("saved_beneficiaries", jsonEncode(savedData));
  }

  /// Load beneficiaries from SharedPreferences
  Future<void> _loadBeneficiariesFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final recentJson =
        jsonDecode(prefs.getString("recent_beneficiaries") ?? "[]") as List;
    final savedJson =
        jsonDecode(prefs.getString("saved_beneficiaries") ?? "[]") as List;
    _recentBeneficiaries.clear();
    _savedBeneficiaries.clear();
    transactionTimestamps.clear();

    _recentBeneficiaries.addAll(recentJson.map((item) {
      final account = BeneficiaryAccount.fromJson(item["account"]);
      final timestamp =
          item["timestamp"] != null ? DateTime.parse(item["timestamp"]) : null;
      if (timestamp != null)
        transactionTimestamps[account.account.number] = timestamp;
      return account;
    }).toList());

    _savedBeneficiaries.addAll(
        savedJson.map((item) => BeneficiaryAccount.fromJson(item)).toList());

    // Apply 24-hour limit on load
    final now = DateTime.now();
    final twentyFourHoursAgo = now.subtract(const Duration(hours: 24));
    final toRemove = _recentBeneficiaries
        .where((acc) =>
            transactionTimestamps[acc.account.number] != null &&
            transactionTimestamps[acc.account.number]!
                .isBefore(twentyFourHoursAgo))
        .toList();
    for (var acc in toRemove) {
      _recentBeneficiaries.remove(acc);
      transactionTimestamps.remove(acc.account.number);
    }
    await saveBeneficiariesToPrefs(); // Update storage after filtering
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
    // dispose other controllers like searchCtrl...
    super.dispose();
  }
}
