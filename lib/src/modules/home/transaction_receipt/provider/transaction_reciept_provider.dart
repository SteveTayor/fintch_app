// ignore_for_file: flutter_style_todos

import "dart:developer";
import "dart:io";

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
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
import 'package:path_provider/path_provider.dart';

final transactionReceiptProvider =
    ChangeNotifierProvider.autoDispose<TransactionReceiptProvider>(
  (ref) => TransactionReceiptProvider(),
);

class TransactionReceiptProvider extends ChangeNotifier {
  late final Future<Uint8List> tradeLendaLogoBytesFuture;
  TransactionReceiptState _state = TransactionReceiptState(
    amount: "0.00",
    isCredit: false,
    reference: "",
    transactionDate: DateTime.now(),
    fromAccountName: "—",
    beneficiaryName: "—",
    statusText: "Unknown",
    transactionType: "",
    beneficiaryBank: "—",
    beneficiaryAccount: "—",
    remark: "—",
    isFromHistory: false,
  );

  TransactionReceiptState get state => _state;

  bool _isLoading = false;
  String? _errorMessage;
  TransactionReceiptProvider() {
    tradeLendaLogoBytesFuture = rootBundle
        .load(AppAssets.logo)
        .then((data) => data.buffer.asUint8List());
  }

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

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
      log("TransactionReceiptProvider initialization error: $e",
          stackTrace: st);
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
      reference: transaction.transactionRef,
      transactionDate: transaction.createdAt,
      fromAccountName: _extractDisplayValue(transaction.fromAccountName) ?? '',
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

  /// Initialize from transfer request data
  void _initializeFromTransferRequest(TransferRequest transferRequest) {
    _state = TransactionReceiptState(
      amount: transferRequest.amount,
      isCredit: false, // Transfer requests are typically debits
      reference: transferRequest.reference,
      transactionDate: DateTime.now(),
      fromAccountName: transferRequest.fromClient,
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
    if (value == null) return "—";
    if (value == false) return "—";
    final stringValue = value.toString();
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

  // Future<void> loadLogo() async {
  //   tradeLendaLogoBytes =
  //       (await rootBundle.load(AppAssets.logo)).buffer.asUint8List();
  // }

  /// Share receipt functionality - Generate PDF and share
  Future<void> shareReceipt(RenderBox box) async {
    try {
      _setLoading(true);
      _errorMessage = null;

      log("Starting PDF generation for transaction receipt");

      // Generate PDF
      final pdfBytes = await _generateReceiptPDF();

      // write to temp file
      final tempDir = await getTemporaryDirectory();
      final fileName = 'transaction_receipt_${_state.reference}.pdf';
      final file = File('${tempDir.path}/$fileName');
      await file.writeAsBytes(pdfBytes);
      log("PDF generated successfully: ${file.path}");

      // verify file exists
      if (!await file.exists()) {
        throw Exception("PDF file not found at ${file.path}");
      }

      // Use the new SharePlus API:
      final shareResult = await SharePlus.instance.share(
        ShareParams(
          files: [
            XFile(
              file.path,
              name: fileName,
              mimeType: 'application/pdf',
            )
          ],
          text:
              'Transaction Receipt for ${_state.transactionType} – ₦${formattedAmount}',
          subject: 'Transaction Receipt – ${_state.reference}',
          sharePositionOrigin: box.localToGlobal(Offset.zero) & box.size,
        ),
      );

      log("Share result: ${shareResult.status}");
      showText("Receipt shared successfully");
    } catch (e, st) {
      _errorMessage = "Failed to generate or share receipt";
      log("Share receipt error: $e", stackTrace: st);
      showText("Failed to share receipt: $e");

      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  /// Generate PDF for transaction receipt
  Future<Uint8List> _generateReceiptPDF() async {
    final logoBytes = await tradeLendaLogoBytesFuture;
    final tradeLendaLogoImage = pw.MemoryImage(logoBytes);
    final pdf = pw.Document();

    // Format currency
    final currencyFormatter = NumberFormat.currency(
      locale: 'en_NG',
      symbol: '₦',
      decimalDigits: 2,
    );

    // Format date
    final dateFormatter = DateFormat('dd MMM yyyy, HH:mm');
    final formattedDate = dateFormatter.format(_state.transactionDate);

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                children: [
                  pw.Text(
                    'TRANSACTION RECEIPT',
                    style: pw.TextStyle(
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.blue900,
                    ),
                  ),
                  pw.Text(
                    formattedDate,
                    style: const pw.TextStyle(
                      fontSize: 12,
                      color: PdfColors.grey700,
                    ),
                  ),
                ],
              ),

              pw.SizedBox(height: 32),

              // Transaction Summary
              pw.Container(
                padding: const pw.EdgeInsets.all(16),
                decoration: pw.BoxDecoration(
                  border: pw.Border.all(color: PdfColors.grey300),
                  borderRadius: pw.BorderRadius.circular(8),
                ),
                child: pw.Column(
                  children: [
                    pw.Text(
                      '${_state.isCredit ? '+' : '-'} ${currencyFormatter.format(double.tryParse(_state.amount) ?? 0)}',
                      style: pw.TextStyle(
                        fontSize: 24,
                        fontWeight: pw.FontWeight.bold,
                        color: PdfColors.blue900,
                      ),
                    ),
                    pw.SizedBox(height: 8),
                    pw.Text(
                      _state.statusText.toUpperCase(),
                      style: pw.TextStyle(
                        fontSize: 14,
                        fontWeight: pw.FontWeight.bold,
                        color: _getPDFStatusColor(_state.statusText),
                      ),
                    ),
                    pw.SizedBox(height: 16),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text('Amount:', style: _labelStyle),
                        pw.Text(
                            currencyFormatter
                                .format(double.tryParse(_state.amount) ?? 0),
                            style: _valueStyle),
                      ],
                    ),
                    pw.SizedBox(height: 8),
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Text('Fee:', style: _labelStyle),
                        pw.Text('₦0.00', style: _valueStyle),
                      ],
                    ),
                  ],
                ),
              ),

              pw.SizedBox(height: 24),

              // Transaction Details
              pw.Text(
                'Transaction Details',
                style: pw.TextStyle(
                  fontSize: 16,
                  fontWeight: pw.FontWeight.bold,
                  color: PdfColors.grey800,
                ),
              ),

              pw.SizedBox(height: 16),

              // Details table
              ..._buildDetailRows([
                ['Transaction Type', _state.transactionType],
                if (_state.beneficiaryName != "—")
                  ['Beneficiary Name', _state.beneficiaryName],
                if (_state.beneficiaryBank != "—")
                  ['Beneficiary Bank', _state.beneficiaryBank],
                if (_state.beneficiaryAccount != "—")
                  ['Beneficiary Account', _state.beneficiaryAccount],
                ['Remark', _state.remark],
                ['Transaction Date', formattedDate],
                ['Transaction Reference', _state.reference],
              ]),

              pw.Spacer(),

              // Footer
              pw.Divider(color: PdfColors.grey300),
              pw.SizedBox(height: 16),
              pw.Center(
                child: pw.Column(
                  children: [
                    pw.Text(
                      'This is a computer-generated receipt',
                      style: const pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.grey600,
                      ),
                    ),
                    pw.SizedBox(height: 4),
                    pw.Text(
                      'Generated on ${DateFormat('dd MMM yyyy, HH:mm').format(DateTime.now())}',
                      style: const pw.TextStyle(
                        fontSize: 10,
                        color: PdfColors.grey600,
                      ),
                    ),
                  ],
                ),
              ),

              // logo + company name
              pw.Row(
                mainAxisAlignment: pw.MainAxisAlignment.center,
                children: [
                  pw.Container(
                    height: 24,
                    width: 24,
                    child: pw.Image(tradeLendaLogoImage),
                  ),
                  pw.SizedBox(width: 8),
                  pw.Text(
                    "TradeLenda",
                    style: pw.TextStyle(
                        fontSize: 12, fontWeight: pw.FontWeight.bold),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );

    return pdf.save();
  }

  /// Build detail rows for PDF
  List<pw.Widget> _buildDetailRows(List<List<String>> details) {
    return details.map((detail) {
      return pw.Container(
        padding: const pw.EdgeInsets.symmetric(vertical: 8),
        decoration: const pw.BoxDecoration(
          border: pw.Border(
            bottom: pw.BorderSide(color: PdfColors.grey200),
          ),
        ),
        child: pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Expanded(
              flex: 2,
              child: pw.Text(detail[0], style: _labelStyle),
            ),
            pw.Expanded(
              flex: 3,
              child: pw.Text(
                detail[1],
                style: _valueStyle,
                textAlign: pw.TextAlign.right,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  /// PDF text styles
  pw.TextStyle get _labelStyle => const pw.TextStyle(
        fontSize: 12,
        color: PdfColors.grey700,
      );

  pw.TextStyle get _valueStyle => pw.TextStyle(
        fontSize: 12,
        fontWeight: pw.FontWeight.normal,
        color: PdfColors.grey900,
      );

  /// Get PDF status color
  PdfColor _getPDFStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'successful':
      case 'completed':
      case 'success':
        return PdfColors.green;
      case 'pending':
      case 'processing':
        return PdfColors.orange;
      case 'failed':
      case 'declined':
      case 'cancelled':
        return PdfColors.red;
      default:
        return PdfColors.grey;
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
