// ignore_for_file: flutter_style_todos

import "dart:async";
import "dart:developer";
import "dart:io";
import "dart:ui" as ui;

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter/rendering.dart";
import "package:flutter/services.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:intl/intl.dart";
import "package:path_provider/path_provider.dart";
import "package:pdf/pdf.dart";
import "package:pdf/widgets.dart" as pw;
import "package:share_plus/share_plus.dart";
import 'package:url_launcher/url_launcher.dart';
import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/base/base_model_response.dart";
import "../../../../services/api/models/transfer/get_alltransactions_response.dart";
import "../../../../services/api/models/transfer/get_transfer_transaction_history_response.dart";
import "../../../../services/api/models/transfer/transfer_request.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../state/transaction_receipt_state.dart";
import "package:path_provider/path_provider.dart";

import "../views/components/transaction_receipt_widget.dart";

final transactionReceiptProvider =
    ChangeNotifierProvider.autoDispose<TransactionReceiptProvider>(
  (ref) => TransactionReceiptProvider(ref),
);
final showFallbackRecipientProvider = StateProvider<bool>((ref) => true);
final showFallbackSenderProvider = StateProvider<bool>((ref) => true);

class TransactionReceiptProvider extends ChangeNotifier {
  final Ref _ref;
  late final Future<Uint8List> tradeLendaLogoBytesFuture;
  TransactionReceiptState _state = TransactionReceiptState(
    amount: "0.00",
    isCredit: false,
    reference: "",
    transactionDate: DateTime.now(),
    senderAccountName: "—",
    senderAccountBank: "—",
    beneficiaryName: "—",
    statusText: "Unknown",
    transactionType: "",
    beneficiaryBank: "—",
    beneficiaryAccount: "—",
    remark: "—",
    isFromHistory: false,
    beneficiaryAccountLogo: "",
    senderAccountNumber: "",
    utilityToken: "",
  );

  TransactionReceiptState get state => _state;

  bool _isLoading = false;
  String? _errorMessage;
  TransactionReceiptProvider(this._ref) {
    tradeLendaLogoBytesFuture = rootBundle
        .load(AppAssets.logo)
        .then((data) => data.buffer.asUint8List());

    _startFallbackTimer(); // <-- Start timeout logic here
  }

  bool get isUtilityTransaction =>
      state.remark.toLowerCase().contains("bill payment");

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  void _startFallbackTimer() async {
    await Future.delayed(const Duration(seconds: 2));
    _ref.read(showFallbackRecipientProvider.notifier).state = false;
    _ref.read(showFallbackSenderProvider.notifier).state = false;
    notifyListeners();
  }

  /// Initializing the provider with either transaction history or transfer request data
  void initializeData({
    AllTransaction? transaction,
    TransferRequest? transferRequest,
  }) {
    try {
      if (transaction != null) {
        print(
          "AllTransactions are here : ${transaction.toJson()}",
        );
        _initializeFromTransaction(transaction);
        if (isUtilityTransaction) {
          Future.microtask(
              () => fetchUtilityToken(navigatorKey.currentContext!));
        }
      } else if (transferRequest != null) {
        print(
          "TransactionRequest are here : ${transferRequest.toJson()}",
        );
        _initializeFromTransferRequest(transferRequest);
      } else {
        throw Exception("Both transaction and transferRequest cannot be null");
      }
    } catch (e, st) {
      _errorMessage = "Failed to initialize transaction data";
      print(
        "TransactionReceiptProvider initialization error: $e",
      );
      print("stacktrace::: $st");
      notifyListeners();
    }
  }

  Future<void> fetchUtilityToken(BuildContext context) async {
    try {
      _setLoading(true);
      final reference = state.reference;
      showLoading("fetching token");

      ApiResponse response = await _ref
          .read(apiServiceProvider)
          .getUtilityElectricityToken(reference);

      if (response != null && response.data != null) {
        final tokenData = response.data["token"];
        final instructions = tokenData["instructions"] ?? "";

// Extract token and unit from instructions string
        final tokenRegex = RegExp(r'^Token:\s+([\d\s]+)', multiLine: true);
        final unitRegex = RegExp(r'Unit:\s+(\d+\.\d+)');

        final tokenMatch = tokenRegex.firstMatch(instructions);
        final unitMatch = unitRegex.firstMatch(instructions);

        final token = tokenMatch?.group(1)?.replaceAll(" ", "") ?? "";
        final unit = unitMatch?.group(1) ?? "";

        final meterNumber = tokenData["accountId"] ?? "";
        // ✅ Extract beneficiary name from operator
        final operator = tokenData["operator"];
        final beneficiaryName = operator?["name"] ?? "—";

        print("Token: $token");
        print("Unit: $unit");
        print("Meter: $meterNumber");

        _state = _state.copyWith(
          utilityToken: token,
          utilityUnit: unit,
          utilityMeterNumber: meterNumber,
          beneficiaryName: beneficiaryName,
        );

        cancelLoading();
        notifyListeners();
      } else {
        cancelLoading();
        // showText("Token not found for this transaction.");
      }
    } catch (e) {
      cancelLoading();
      showText("Error retrieving token.");
      debugPrint("Token fetch error: $e");
    } finally {
      cancelLoading();
      _setLoading(false);
    }
  }

  /// Initialize from transaction history data
  void _initializeFromTransaction(AllTransaction? transaction) {
    print(
        "Received transaction for receipt: raw transaction=${transaction!.toJson()}");

    final isCredit = transaction.credit != null && transaction.credit != 0;
    print('Is credit is::... ${isCredit}');

    final amount =
        isCredit ? transaction.credit! : (transaction.debit ?? "0.00");
    print('Is amount available is::... ${amount}');
    try {
      _state = TransactionReceiptState(
        amount: amount.toString(),
        isCredit: isCredit,
        beneficiaryAccountLogo: "",
        reference: (transaction.metadata?.txnId != null &&
                transaction.metadata!.txnId!.isNotEmpty)
            ? transaction.metadata!.txnId!
            : (transaction.transactionRef ?? "-"), // safely fallback
        transactionDate: transaction.createdAt,
        senderAccountName:
            _extractDisplayValue(transaction.fromAccountName) ?? "",
        senderAccountBank: _extractDisplayValue(transaction.fromBankName) ?? "",
        senderAccountNumber: transaction.fromAccount ?? "-",
        beneficiaryName: _extractDisplayValue(transaction.toAccountName) ?? "",
        statusText: transaction.transactionStatus ?? "Unknown",
        transactionType: transaction.transactionType ?? "",
        beneficiaryBank: _extractDisplayValue(transaction.toBankName),
        beneficiaryAccount:
            _extractDisplayValue(transaction.toWalletAccountNumber),
        remark: (transaction.narration?.isEmpty ?? true)
            ? "—"
            : transaction.narration!,
        isFromHistory: true,
        transactionFee: _extractDisplayValue(transaction.transferFee) ?? "",
      );
      if ((state.remark.toLowerCase().contains("cable") ||
          state.remark.toLowerCase().contains("data bundle purchase") ||
          state.remark.toLowerCase().contains("airtime"))) {
        final benficiaryName = transaction.narration;
        _state = _state.copyWith(
          beneficiaryName: benficiaryName,
        );
      }
      // print("✅ Initialized state:\n"
      //     "Amount: ${_state.amount}\n"
      //     "Is Credit: ${_state.isCredit}\n"
      //     "Beneficiary Logo: ${_state.beneficiaryAccountLogo}\n"
      //     "Reference: ${_state.reference}\n"
      //     "Transaction Date: ${_state.transactionDate}\n"
      //     "Sender Name: ${_state.senderAccountName}\n"
      //     "Sender Bank: ${_state.senderAccountBank}\n"
      //     "Sender Account: ${_state.senderAccountNumber}\n"
      //     "Beneficiary Name: ${_state.beneficiaryName}\n"
      //     "Status Text: ${_state.statusText}\n"
      //     "Transaction Type: ${_state.transactionType}\n"
      //     "Beneficiary Bank: ${_state.beneficiaryBank}\n"
      //     "Beneficiary Account: ${_state.beneficiaryAccount}\n"
      //     "Remark: ${_state.remark}\n"
      //     "From History: ${_state.isFromHistory}");
    } catch (e, st) {
      print(
        "❌ Exception in _initializeFromTransaction: $e",
      );

      print("❌ Error occurred while initializing transaction receipt state");
      print("Exception: $e");
      print("Stacktrace: $st");
    }

    notifyListeners();
  }

  String maskAccountNumber(String accountNumber) {
    String last4 = accountNumber.substring(accountNumber.length - 4);
    String masked = "*" * (accountNumber.length - 4);
    return masked + last4;
  }

  /// Initialize from transfer request data
  void _initializeFromTransferRequest(TransferRequest transferRequest) {
    _state = TransactionReceiptState(
      amount: transferRequest.amount,
      isCredit: false, // Transfer requests are typically debits
      beneficiaryAccountLogo: "",
      reference: transferRequest.reference,
      transactionDate: DateTime.now(),
      senderAccountName: transferRequest.fromClient,
      senderAccountBank: transferRequest.fromAccount,
      senderAccountNumber: transferRequest.fromClientId,
      beneficiaryName: transferRequest.toClient,
      statusText: "Successful",
      transactionType: transferRequest.transferType,
      beneficiaryBank: transferRequest.toBank,
      beneficiaryAccount: transferRequest.toAccount,
      remark: transferRequest.remark.isEmpty ? "—" : transferRequest.remark,
      isFromHistory: false,
    );

    log("Initialized from transfer request: ${transferRequest.reference}");
    notifyListeners();
  }

  /// Extract display value from dynamic/nullable fields
  String _extractDisplayValue(dynamic value) {
    if (value == null ||
        value == false ||
        value.toString().toLowerCase() == "false") {
      return "—";
    }
    final stringValue = value.toString().trim();
    return stringValue.isEmpty ? "—" : stringValue;
  }

  /// Copy transaction reference to clipboard
  Future<void> copyToClipboard(String text) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
      log("Transaction reference copied to clipboard: $text");
      showText("Transaction reference copied to clipboard: $text'");
      // You can add a toast/snackbar notification here if needed
    } catch (e, st) {
      _errorMessage = "Failed to copy to clipboard";
      log("Copy to clipboard error: $e", stackTrace: st);
      notifyListeners();
    }
  }

  /// Navigate back to dashboard or pop based on data source
  void navigateToDashboard() {
    try {
      if (_state.isFromHistory) {
        // If from transaction history, just pop back
        // navigator.pop();
        if (navigator.canPop()) {
          navigator.pop();
          log("Popped back to previous screen");
        } else {
          navigator.pushNamedAndRemoveUntil(
            DashboardScreen.routeName,
            (route) => false,
          );
          log("Navigated to dashboard and cleared stack");
        }
        // navigator.pushNamed(
        //   DashboardScreen.routeName,
        //   // (route) => false,
        // );
        log("Popped back from transaction history");
      } else {
        // If from transfer request, navigate to dashboard and clear stack
        navigator.pushNamedAndRemoveUntil(
          DashboardScreen.routeName,
          (route) => false,
        );
        // navigator.pushReplacementNamed(DashboardScreen.routeName);

        log("Navigated to dashboard from transfer request");
      }
    } catch (e, st) {
      _errorMessage = "Failed to navigate";
      log("Navigation error: $e", stackTrace: st);
      notifyListeners();
    }
  }

  void onSupportPressed() async {
    final ref = state.reference;
    final subject = Uri.encodeComponent("Transaction Issue: $ref");
    final body = Uri.encodeComponent(
      "Hello,\n\nI have a complaint about a transaction with the reference: $ref.\n\nPlease assist.\n\nThanks.",
    );

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'support@tradelenda.com', // <-- support email
      query: 'subject=$subject&body=$body',
    );

    // if (await canLaunchUrl(emailUri)) {
    await launchUrl(emailUri);
    notifyListeners();
    // } else {
    // print("❌ Could not launch email composer");
    // }
  }

  /// Handle support button press
  // void onSupportPressed() {
  //   try {
  //     // TODO: Implement support functionality
  //     // This could open a help center, chat support, or contact form
  //     log("Support button pressed - implement support functionality");
  //     showText("Support coming soon");
  //   } catch (e, st) {
  //     _errorMessage = "Failed to open support";
  //     log("Support error: $e", stackTrace: st);
  //     notifyListeners();
  //   }
  // }

  Future<void> shareReceiptAsImage() async {
    try {
      _setLoading(true);
      // Navigate to the share screen
      await navigator.pushNamed(
        TransactionReceiptShareScreen.routeName,
        arguments: _state,
      );
    } catch (e) {
      log("shareReceiptAsImage error: $e");
      showText("Failed to share receipt: $e");
    } finally {
      _setLoading(false);
    }
  }

  /// Refresh transaction data (useful for pending transactions)
  Future<void> refreshTransaction() async {
    if (_state.isFromHistory) {
      // For historical transactions, we might want to refetch the latest status
      // This would require the transaction ID and the api service call
      log("Refresh transaction called for historical transaction");
    } else {
      // For transfer requests, we might want to check the status
      log("Refresh transaction called for transfer request");
    }
  }

  /// Set loading state
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  /// Clear any error messages
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  /// Validate transaction data
  bool get isValidTransaction {
    return _state.reference.isNotEmpty &&
        _state.amount != "0.00" &&
        _state.transactionType.isNotEmpty;
  }

  /// Get formatted amount for display
  String get formattedAmount {
    try {
      final amount = double.tryParse(_state.amount) ?? 0.0;
      return amount.toStringAsFixed(2);
    } catch (e) {
      return _state.amount;
    }
  }

  /// Check if transaction is successful
  bool get isSuccessful {
    return _state.statusText.toLowerCase() == "successful" ||
        _state.statusText.toLowerCase() == "completed" ||
        _state.statusText.toLowerCase() == "success";
  }

  /// Check if transaction is pending
  bool get isPending {
    return _state.statusText.toLowerCase() == "pending" ||
        _state.statusText.toLowerCase() == "processing";
  }

  /// Check if transaction failed
  bool get isFailed {
    return _state.statusText.toLowerCase() == "failed" ||
        _state.statusText.toLowerCase() == "declined" ||
        _state.statusText.toLowerCase() == "cancelled";
  }

  @override
  void dispose() {
    log("TransactionReceiptProvider disposed");
    super.dispose();
  }
}
