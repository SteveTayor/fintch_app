import "dart:async";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/transfer/get_alltransactions_response.dart";
import "../../../../services/api/models/transfer/get_transfer_transaction_history_response.dart";

final transactionHistoryProvider = ChangeNotifierProvider(
  (ref) => TransactionHistoryProvider(ref.read(apiServiceProvider)),
);

// class TransactionHistoryProvider extends ChangeNotifier {
//   final ApiService _service;

//   TransactionHistoryProvider(this._service);

//   // state
//   bool isLoading = false;
//   String? errorMessage;

//   // Data
//   List<TransferTransaction> items = [];

//   // Search controller - managed by provider
//   final searchController = TextEditingController();

//   // Pagination
//   int page = 0;
//   final int pageSize = 20;

//   String _searchTerm = "";
//   bool get hasMore => items.length % pageSize == 0;

//   /// to load the first page of transactions.
//   Future<void> loadTransactions() async {
//     page = 0;
//     items.clear();
//     await _fetchPage();
//   }

//   /// Call when the search box changes.
//   void setSearchTerm(String term) {
//     _searchTerm = term.trim().toLowerCase();
//     log("Search term set to: $_searchTerm");
//     notifyListeners();
//   }

//   List<TransferTransaction> get filteredItems {
//     if (_searchTerm.isEmpty) return items;

//     return items.where((tx) {
//       // Search across multiple fields for better results
//       final searchFields = [
//         tx.transactionType.toLowerCase(),
//         tx.transactionRef.toLowerCase(),
//         tx.narration.toLowerCase(),
//         tx.fromAccountName?.toString().toLowerCase() ?? "",
//         tx.toAccountName?.toString().toLowerCase() ?? "",
//         tx.toBankName?.toString().toLowerCase() ?? "",
//         tx.transactionStatus.toLowerCase(),
//       ];

//       // Check if any field contains the search term
//       return searchFields.any((field) => field.contains(_searchTerm));
//     }).toList();
//   }

//   /// Get current search term
//   String get searchTerm => _searchTerm;

//   /// Handle search input changes
//   void onSearchChanged(String? value) {
//     setSearchTerm(value!);
//   }

//   void onClearSearch() {
//     _searchTerm = "";
//     searchController.clear();
//     log("Search cleared");
//     notifyListeners();
//   }

//   Future<void> refresh() async {
//     await loadTransactions();
//   }

//   /// Call this to load the next page (appended to [items]).
//   Future<void> loadMore() async {
//     if (isLoading || !hasMore) return;
//     page++;
//     await _fetchPage();
//   }

//   Future<void> _fetchPage() async {
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();

//     try {
//       showLoading("Loading transactions...");
//       final transactionHistoryItems =
//           await _service.getTransferTransactionHistory(
//         page: page,
//         limit: pageSize,
//       );
//       items.addAll(transactionHistoryItems.transaction);
//       cancelLoading();
//     } on TradeLendaException catch (e) {
//       errorMessage = e.message;
//       showError(e);
//       cancelLoading();
//       log("TransactionHistoryProvider error: ${e.message}");
//     } catch (e, st) {
//       errorMessage = "Unexpected error loading transactions";
//       showError(Exception(errorMessage));

//       cancelLoading();
//       log("TransactionHistoryProvider unexpected error: $e", stackTrace: st);
//     } finally {
//       isLoading = false;

//       cancelLoading();
//       notifyListeners();
//     }
//   }

//   /// Handle support button press
//   void onSupportPressed() {
//     try {
//       // TODO: Implement support functionality
//       // This could open a help center, chat support, or contact form
//       log("Support button pressed - implement support functionality");
//       showText("Support coming soon");
//     } catch (e, st) {
//       log("Support error: $e", stackTrace: st);
//       notifyListeners();
//     }
//   }

//   /// Returns the most recent transaction
//   TransferTransaction? get latestTransaction {
//     if (items.isEmpty) return null;

//     // sorted by date
//     items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
//     return items.first;
//   }

//   @override
//   void dispose() {
//     searchController.dispose();
//     super.dispose();
//   }
// }

class TransactionHistoryProvider extends ChangeNotifier {
  final ApiService _service;

  TransactionHistoryProvider(this._service);

  bool isLoading = false;
  String? errorMessage;

  List<AllTransaction> _allItems = [];
  List<AllTransaction> _pagedItems = [];
  int _page = 0;
  final int _pageSize = 20;
  String _searchTerm = "";
  final TextEditingController searchController = TextEditingController();
  Timer? _debounce;

  // ───── GETTERS ──────────────────────────────────────────────

  List<AllTransaction> get items => _pagedItems;
  List<AllTransaction> get allItems => _allItems;
  bool get hasMore => _pagedItems.length < _allItems.length;
  String get searchTerm => _searchTerm;

  List<AllTransaction> get filteredItems {
    if (_searchTerm.isEmpty) return _pagedItems;

    return _allItems.where((tx) {
      final searchFields = [
        tx.transactionType.toString().toLowerCase(),
        tx.transactionReference?.toLowerCase() ?? "",
        tx.metadata?.txnId?.toLowerCase() ?? "",
        tx.narration?.toLowerCase() ?? "",
        tx.fromAccountName?.toLowerCase() ?? "",
        tx.toAccountName?.toLowerCase() ?? "",
        tx.toBankName?.toLowerCase() ?? "",
        tx.transactionStatus.toString().toLowerCase(),
      ];
      return searchFields.any((field) => field.contains(_searchTerm));
    }).toList();
  }

  AllTransaction? get latestTransaction {
    if (_allItems.isEmpty) return null;
    _allItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return _allItems.first;
  }

  // ───── PUBLIC METHODS ───────────────────────────────────────

  Future<void> loadTransactions() async {
    _page = 0;
    _pagedItems.clear();
    _allItems.clear();
    await _fetchAllTransactions();
    _loadPage();
  }

  Future<void> loadMore() async {
    if (isLoading || !hasMore) return;
    _loadPage();
  }

  Future<void> refresh() async {
    await loadTransactions();
  }

  void setSearchTerm(String term) {
    _searchTerm = term.trim().toLowerCase();
    _page = 0;
    _pagedItems.clear();
    _loadPage();
    notifyListeners();
  }

  void onSearchChanged(String? value) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      setSearchTerm(value ?? "");
    });
  }

  void onClearSearch() {
    _searchTerm = "";
    searchController.clear();
    _page = 0;
    _pagedItems.clear();
    _loadPage();
    notifyListeners();
  }

  void onSupportPressed() {
    try {
      log("Support button pressed - implement support functionality");
      showText("Support coming soon");
    } catch (e, st) {
      log("Support error: $e", stackTrace: st);
    }
  }

  // ───── PRIVATE METHODS ──────────────────────────────────────

  Future<void> _fetchAllTransactions() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      showLoading("Loading transactions...");
      final response = await _service.getAllTransactionHistory();
      _allItems = response.transactions
        ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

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
      notifyListeners();
    }
  }

  void _loadPage() {
    if (_pagedItems.length >= _allItems.length) return;
    final start = _page * _pageSize;
    final end = (start + _pageSize).clamp(0, _allItems.length);
    _pagedItems.addAll(_allItems.sublist(start, end));
    _page++;
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }
}
