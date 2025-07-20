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

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../reuseable/utils/show_text.dart";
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
    TransferTransaction? transaction,
    TransferRequest? transferRequest,
  }) {
    try {
      if (transaction != null) {
        _initializeFromTransaction(transaction);
      } else if (transferRequest != null) {
        _initializeFromTransferRequest(transferRequest);
      } else {
        throw Exception("Both transaction and transferRequest cannot be null");
      }
    } catch (e, st) {
      _errorMessage = "Failed to initialize transaction data";
      log(
        "TransactionReceiptProvider initialization error: $e",
        stackTrace: st,
      );
      notifyListeners();
    }
  }

  /// Initialize from transaction history data
  void _initializeFromTransaction(TransferTransaction transaction) {
    final isCredit =
        transaction.credit != null && transaction.credit!.isNotEmpty;
    final amount =
        isCredit ? transaction.credit! : (transaction.debit ?? "0.00");

    _state = TransactionReceiptState(
      amount: amount,
      isCredit: isCredit,
      beneficiaryAccountLogo: "",
      reference: transaction.transactionRef,
      transactionDate: transaction.createdAt,
      senderAccountName:
          _extractDisplayValue(transaction.fromAccountName) ?? "",
      senderAccountBank: _extractDisplayValue(transaction.fromBankName) ?? "",
      senderAccountNumber: transaction.fromAccount ?? "-",
      beneficiaryName: _extractDisplayValue(transaction.toAccountName) ?? "",
      statusText: transaction.transactionStatus,
      transactionType: transaction.transactionType,
      beneficiaryBank: _extractDisplayValue(transaction.toBankName),
      beneficiaryAccount: _extractDisplayValue(transaction.toAccount),
      remark: transaction.narration.isEmpty ? "—" : transaction.narration,
      isFromHistory: true,
    );

    log("Initialized from transaction: ${transaction.transactionRef}");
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
      statusText: "Pending",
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
        navigator.pop();
        log("Popped back from transaction history");
      } else {
        // If from transfer request, navigate to dashboard and clear stack
        navigator.pushNamedAndRemoveUntil(
          DashboardScreen.routeName,
          (route) => false,
        );
        log("Navigated to dashboard from transfer request");
      }
    } catch (e, st) {
      _errorMessage = "Failed to navigate";
      log("Navigation error: $e", stackTrace: st);
      notifyListeners();
    }
  }

  /// Handle support button press
  void onSupportPressed() {
    try {
      // TODO: Implement support functionality
      // This could open a help center, chat support, or contact form
      log("Support button pressed - implement support functionality");
      showText("Support coming soon");
    } catch (e, st) {
      _errorMessage = "Failed to open support";
      log("Support error: $e", stackTrace: st);
      notifyListeners();
    }
  }

  Future<void> shareReceiptAsImage() async {
    try {
      _setLoading(true);
      // Navigate to the share screen
      unawaited(
        navigator.pushNamed(
          TransactionReceiptShareScreen.routeName,
          arguments: _state,
        ),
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
