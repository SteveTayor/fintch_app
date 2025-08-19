import "dart:async";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../../reuseable/components/loading/show_loading.dart";
import "../../../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../../../reuseable/utils/show_error.dart";
import "../../../../../../reuseable/utils/show_text.dart";
import "../../../../../../services/api/api_service.dart";
import "../../../../../../services/api/models/transfer/get_alltransactions_response.dart";
import "../../../model/monthly_transaction_summary.dart";

final updatedTransactionHistoryNotifier = ChangeNotifierProvider(
  (ref) => UpdatedTransactionHistoryNotifier(ref.read(apiServiceProvider)),
);

class UpdatedTransactionHistoryNotifier extends ChangeNotifier {
  final ApiService _service;

  UpdatedTransactionHistoryNotifier(this._service);

  bool isLoading = false;
  String? errorMessage;

  List<AllTransaction> _allItems = [];
  List<AllTransaction> _pagedItems = [];
  int _page = 0;
  final int _pageSize = 20;
  String _searchTerm = "";
  final TextEditingController searchController = TextEditingController();
  Timer? _debounce;

  // New properties for monthly grouping
  DateTime _selectedMonth = DateTime.now();
  List<MonthlyTransactionSummary> _monthlySummaries = [];
  bool _isMonthSelectorOpen = false;

  // ───── GETTERS ──────────────────────────────────────────────

  List<AllTransaction> get items => _pagedItems;
  List<AllTransaction> get allItems => _allItems;
  bool get hasMore => _pagedItems.length < _allItems.length;
  String get searchTerm => _searchTerm;

  DateTime get selectedMonth => _selectedMonth;
  List<MonthlyTransactionSummary> get monthlySummaries => _monthlySummaries;
  bool get isMonthSelectorOpen => _isMonthSelectorOpen;

  // Get current month summary
  MonthlyTransactionSummary? get currentMonthSummary {
    try {
      return _monthlySummaries.firstWhere(
        (summary) =>
            summary.month.year == _selectedMonth.year &&
            summary.month.month == _selectedMonth.month,
      );
    } catch (e) {
      return null;
    }
  }

  // Get formatted month/year string
  String get selectedMonthFormatted {
    const months = [
      'JANUARY',
      'FEBRUARY',
      'MARCH',
      'APRIL',
      'MAY',
      'JUNE',
      'JULY',
      'AUGUST',
      'SEPTEMBER',
      'OCTOBER',
      'NOVEMBER',
      'DECEMBER'
    ];
    return '${months[_selectedMonth.month - 1]} ${_selectedMonth.year}';
  }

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

  // Future<void> loadTransactions() async {
  //   _page = 0;
  //   _pagedItems.clear();
  //   _allItems.clear();
  //   await _fetchAllTransactions();
  //   _loadPage();
  // }
  // Update the loadTransactions method to call _groupTransactionsByMonth
  Future<void> loadTransactions() async {
    _page = 0;
    _pagedItems.clear();
    _allItems.clear();
    await _fetchAllTransactions();
    _groupTransactionsByMonth(); // Add this line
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

  // New methods for month selection
  void toggleMonthSelector() {
    _isMonthSelectorOpen = !_isMonthSelectorOpen;
    notifyListeners();
  }

  // Update the selectMonth method to properly filter
  void selectMonth(DateTime month) {
    _selectedMonth = DateTime(month.year, month.month);
    _isMonthSelectorOpen = false;
    _page = 0;
    _pagedItems.clear();
    _searchTerm = "";
    searchController.clear();

    // Filter transactions for selected month and reload
    _filterTransactionsBySelectedMonth();
    _loadPage();
    notifyListeners();
  }

  void onAnalysisPressed() {
    try {
      log("Analysis button pressed for ${selectedMonthFormatted}");
      showText("Analysis feature coming soon");
    } catch (e, st) {
      log("Analysis error: $e", stackTrace: st);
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
      log("UpdatedTransactionHistoryNotifier error: ${e.message}");
    } catch (e, st) {
      errorMessage = "Unexpected error loading transactions";
      showError(Exception(errorMessage));
      cancelLoading();
      log("UpdatedTransactionHistoryNotifier unexpected error: $e",
          stackTrace: st);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  void _groupTransactionsByMonth() {
    Map<String, List<AllTransaction>> groupedTransactions = {};

    // Group transactions by month-year
    for (var transaction in _allItems) {
      final monthKey =
          '${transaction.createdAt.year}-${transaction.createdAt.month}';
      if (!groupedTransactions.containsKey(monthKey)) {
        groupedTransactions[monthKey] = [];
      }
      groupedTransactions[monthKey]!.add(transaction);
    }

    // Create monthly summaries
    _monthlySummaries.clear();

    for (var entry in groupedTransactions.entries) {
      final transactions = entry.value;
      final firstTransaction = transactions.first;
      final month = DateTime(
          firstTransaction.createdAt.year, firstTransaction.createdAt.month);

      double totalIn = 0.0;
      double totalOut = 0.0;

      for (var tx in transactions) {
        final isCredit =
            tx.credit != null && !tx.credit.toString().startsWith('-');
        if (isCredit) {
          totalIn += double.tryParse(tx.credit.toString()) ?? 0.0;
        } else {
          totalOut += double.tryParse(tx.debit?.toString() ?? '0') ?? 0.0;
        }
      }

      const months = [
        'JANUARY',
        'FEBRUARY',
        'MARCH',
        'APRIL',
        'MAY',
        'JUNE',
        'JULY',
        'AUGUST',
        'SEPTEMBER',
        'OCTOBER',
        'NOVEMBER',
        'DECEMBER'
      ];

      final monthYear = '${months[month.month - 1]} ${month.year}';

      _monthlySummaries.add(MonthlyTransactionSummary(
        month: month,
        monthYear: monthYear,
        totalIn: totalIn,
        totalOut: totalOut,
        transactions: transactions,
      ));
    }

    // Sort by date descending (newest first)
    _monthlySummaries.sort((a, b) => b.month.compareTo(a.month));

    // Set selected month to the most recent month if not already set
    if (_monthlySummaries.isNotEmpty &&
        !_monthlySummaries.any((s) =>
            s.month.year == _selectedMonth.year &&
            s.month.month == _selectedMonth.month)) {
      _selectedMonth = _monthlySummaries.first.month;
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

// Add these new methods for filtering

  void filterByMonth(int month, int year) {
    final selectedDate = DateTime(year, month);
    _selectedMonth = selectedDate;
    _isMonthSelectorOpen = false;
    _page = 0;
    _pagedItems.clear();
    _searchTerm = "";
    searchController.clear();

    // Filter transactions for the selected month
    _filterTransactionsBySelectedMonth();
    _loadPage();
    notifyListeners();
  }

  void filterByTimeFrame(DateTime startDate, DateTime endDate) {
    _page = 0;
    _pagedItems.clear();
    _searchTerm = "";
    searchController.clear();

    // Filter transactions by date range
    final filtered = _allItems.where((transaction) {
      final transactionDate = transaction.createdAt;
      return transactionDate
              .isAfter(startDate.subtract(const Duration(days: 1))) &&
          transactionDate.isBefore(endDate.add(const Duration(days: 1)));
    }).toList();

    // Temporarily store filtered results
    _allItems = filtered;
    _loadPage();
    notifyListeners();
  }

  void _filterTransactionsBySelectedMonth() {
    // Filter all items by selected month
    final monthTransactions = _allItems.where((transaction) {
      final transactionDate = transaction.createdAt;
      return transactionDate.year == _selectedMonth.year &&
          transactionDate.month == _selectedMonth.month;
    }).toList();

    // Temporarily update _allItems for pagination
    _allItems = monthTransactions;
  }

// Add method to reset filters and show all transactions
  void resetFilters() {
    _page = 0;
    _pagedItems.clear();
    _searchTerm = "";
    searchController.clear();
    _selectedMonth = DateTime.now();

    // Reload all transactions
    loadTransactions();
  }

  @override
  void dispose() {
    searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }
}
