import "dart:developer";

import "package:flutter/foundation.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/transfer/get_transfer_transaction_history_response.dart";

final transactionHistoryProvider =
    ChangeNotifierProvider.autoDispose<TransactionHistoryProvider>(
  (ref) => TransactionHistoryProvider(ref.read(apiServiceProvider)),
);

class TransactionHistoryProvider extends ChangeNotifier {
  final ApiService _service;

  TransactionHistoryProvider(this._service);

  // state
  bool isLoading = false;
  String? errorMessage;

  // Data
  List<TransferTransaction> items = [];

  // Search controller - managed by provider
  final searchController = TextEditingController();

  // Pagination
  int page = 0;
  final int pageSize = 20;

  String _searchTerm = "";
  bool get hasMore => items.length % pageSize == 0;

  /// to load the first page of transactions.
  Future<void> loadTransactions() async {
    page = 0;
    items.clear();
    await _fetchPage();
  }

  /// Call when the search box changes.
  void setSearchTerm(String term) {
    _searchTerm = term.trim().toLowerCase();
    log("Search term set to: $_searchTerm");
    notifyListeners();
  }

  List<TransferTransaction> get filteredItems {
    if (_searchTerm.isEmpty) return items;

    return items.where((tx) {
      // Search across multiple fields for better results
      final searchFields = [
        tx.transactionType.toLowerCase(),
        tx.transactionRef.toLowerCase(),
        tx.narration.toLowerCase(),
        tx.fromAccountName?.toString().toLowerCase() ?? "",
        tx.toAccountName?.toString().toLowerCase() ?? "",
        tx.toBankName?.toString().toLowerCase() ?? "",
        tx.transactionStatus.toLowerCase(),
      ];

      // Check if any field contains the search term
      return searchFields.any((field) => field.contains(_searchTerm));
    }).toList();
  }

  /// Get current search term
  String get searchTerm => _searchTerm;

  /// Handle search input changes
  void onSearchChanged(String? value) {
    setSearchTerm(value!);
  }

  void onClearSearch() {
    _searchTerm = "";
    searchController.clear();
    log("Search cleared");
    notifyListeners();
  }

  Future<void> refresh() async {
    await loadTransactions();
  }

  /// Call this to load the next page (appended to [items]).
  Future<void> loadMore() async {
    if (isLoading || !hasMore) return;
    page++;
    await _fetchPage();
  }

  Future<void> _fetchPage() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      showLoading("Loading transactions...");
      final transactionHistoryItems =
          await _service.getTransferTransactionHistory(
        page: page,
        limit: pageSize,
      );
      items.addAll(transactionHistoryItems.transaction);
      cancelLoading();
    } on TradeLendaException catch (e) {
      errorMessage = e.message;
      showError(e);
      cancelLoading();
      log("TransactionHistoryProvider error: ${e.message}");
    } catch (e, st) {
      errorMessage = "Unexpected error loading transactions";
      showError(Exception(errorMessage));

      cancelLoading();
      log("TransactionHistoryProvider unexpected error: $e", stackTrace: st);
    } finally {
      isLoading = false;

      cancelLoading();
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
      log("Support error: $e", stackTrace: st);
      notifyListeners();
    }
  }

  /// Returns the most recent transaction
  TransferTransaction? get latestTransaction {
    if (items.isEmpty) return null;

    // sorted by date
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items.first;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
