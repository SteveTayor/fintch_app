import "dart:async";
import "dart:convert";
import "dart:developer";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../../configs/route_config.dart";
import "../../../../../../reuseable/components/loading/show_loading.dart";
import "../../../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../../../reuseable/utils/show_error.dart";
import "../../../../../../reuseable/utils/show_text.dart";
import "../../../../../../services/api/api_service.dart";
import "../../../../../../services/api/models/transfer/get_alltransactions_response.dart";
import "../../../../../more/more/views/tawk_view.dart";
import "../../../model/monthly_transaction_summary.dart";

final updatedTransactionHistoryNotifier = ChangeNotifierProvider(
  (ref) => UpdatedTransactionHistoryNotifier(ref.read(apiServiceProvider)),
);

class UpdatedTransactionHistoryNotifier extends ChangeNotifier {
  final ApiService _service;

  UpdatedTransactionHistoryNotifier(this._service);

  bool isLoading = false;
  String? errorMessage;

  // Master list returned from API (never overwritten)
  List<AllTransaction> _fetchedItems = [];

  // Display list used for pagination/filtering
  List<AllTransaction> _allItems = [];
  List<AllTransaction> _pagedItems = [];
  int _page = 0;
  final int _pageSize = 20;
  String _searchTerm = "";
  final TextEditingController searchController = TextEditingController();
  Timer? _debounce;

  // Monthly grouping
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

  // List<AllTransaction> get filteredItems {
  //   if (_searchTerm.isEmpty) {
  //     return _allItems.isNotEmpty
  //         ? _pagedItems
  //         : _allItems; // Fallback to _allItems if _pagedItems is empty
  //   }
  //   return _allItems.where((tx) {
  //     final searchFields = [
  //       tx.transactionType.toString().toLowerCase(),
  //       tx.transactionReference?.toLowerCase() ?? "",
  //       tx.metadata?.txnId?.toLowerCase() ?? "",
  //       tx.narration?.toLowerCase() ?? "",
  //       tx.fromAccountName?.toLowerCase() ?? "",
  //       tx.toAccountName?.toLowerCase() ?? "",
  //       tx.toBankName?.toLowerCase() ?? "",
  //       tx.transactionStatus.toString().toLowerCase(),
  //     ];
  //     return searchFields.any((field) => field.contains(_searchTerm));
  //   }).toList();
  // }
  List<AllTransaction> get filteredItems {
    // If no search, show paged items (normal browsing)
    if (_searchTerm.isEmpty) {
      return _pagedItems;
    }

    // If searching, filter from the current _allItems (which already respects month/time filters)
    final term = _searchTerm;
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
      return searchFields.any((field) => field.contains(term));
    }).toList();
  }

  AllTransaction? get latestTransaction {
    if (_fetchedItems.isEmpty) return null;
    _fetchedItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return _fetchedItems.first;
  }

  // New public getter to expose transactions
  List<AllTransaction> get allTransactionsInit =>
      List<AllTransaction>.from(_fetchedItems);

  // ───── PUBLIC METHODS ───────────────────────────────────────
  Future<void> loadTransactions() async {
    _page = 0;
    _pagedItems.clear();
    _allItems.clear();
    _fetchedItems.clear();
    print(
        'Starting loadTransactions, initial _fetchedItems length: ${_fetchedItems.length}');
    await _fetchAllTransactions();
    print('After fetch, _fetchedItems length: ${_fetchedItems.length}');
    _groupTransactionsByMonth();
    _applyMonthFilter(_selectedMonth);
    _loadPage();
  }

  Future<void> loadMore() async {
    if (isLoading || !hasMore) return;
    _loadPage();
  }

  Future<void> refresh() async {
    await loadTransactions();
  }

  // void setSearchTerm(String term) {
  //   _searchTerm = term.trim().toLowerCase();
  //   _page = 0;
  //   _pagedItems.clear();
  //   _loadPage();
  //   notifyListeners();
  // }

  void setSearchTerm(String term) {
    _searchTerm = term.trim().toLowerCase();
    // For search we don't change pagination state — searching shows all matches from _allItems.
    // Resetting page/paged items would confuse the normal browsing flow, so leave them intact.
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
    // Reset pagination to first page for normal brow
    _page = 0;
    _pagedItems.clear();
    _loadPage();
    notifyListeners();
  }

  void onSupportPressed() {
    try {
      log("Support button pressed");
      navigator.pushNamed(TawkChatScreen.routeName);
      // showText("Support coming soon");
    } catch (e, st) {
      log("Support error: $e", stackTrace: st);
    }
  }

  // Month selector toggle (keeps UI behaviour if you still want the small dropdown)
  void toggleMonthSelector() {
    _isMonthSelectorOpen = !_isMonthSelectorOpen;
    notifyListeners();
  }

  // Use when selecting from the small inline monthly list
  void selectMonth(DateTime month) {
    _selectedMonth = DateTime(month.year, month.month);
    _isMonthSelectorOpen = false;
    _page = 0;
    _pagedItems.clear();
    _searchTerm = "";
    searchController.clear();

    print(
        'Before applying filter for month: ${month.month}/${month.year}, _fetchedItems length: ${_fetchedItems.length}');
    _applyMonthFilter(_selectedMonth);
    print('After applying filter, _allItems length: ${_allItems.length}');
    _loadPage();
    print('After loadPage, _pagedItems length: ${_pagedItems.length}');
    notifyListeners();
  }

  // void onAnalysisPressed() {
  //   try {
  //     log("Analysis button pressed for ${selectedMonthFormatted}");
  //     showText("Analysis feature coming soon");
  //   } catch (e, st) {
  //     log("Analysis error: $e", stackTrace: st);
  //   }
  // }

  // ───── PRIVATE METHODS ──────────────────────────────────────
  Future<void> _fetchAllTransactions() async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      print('Starting _fetchAllTransactions...');
      showLoading("Loading transactions...");
      final response = await _service.getAllTransactionHistory();
      print('API response received: ${jsonEncode(response.toJson())}');
      _fetchedItems = response.transactions ?? []; // Ensure null safety
      print(
          'Raw transactions from response: ${response.transactions?.length ?? 0}, _fetchedItems length: ${_fetchedItems.length}');
      if (_fetchedItems.isEmpty) {
        print('Warning: No transactions in API response or after assignment');
      } else {
        _fetchedItems
            .forEach((tx) => print('Fetched transaction: ${tx.createdAt}'));
      }
      _fetchedItems.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      cancelLoading();
    } on TradeLendaException catch (e) {
      errorMessage = e.message;
      print('TradeLendaException: $e');
      showError(e);
      cancelLoading();
    } catch (e, st) {
      errorMessage = "Unexpected error loading transactions";
      print('Unexpected error: $e, StackTrace: $st');
      showError(Exception(errorMessage));
      cancelLoading();
    } finally {
      isLoading = false;
      print(
          'Finished _fetchAllTransactions, _fetchedItems length: ${_fetchedItems.length}');
      notifyListeners();
    }
  }

  void _groupTransactionsByMonth() {
    final Map<String, List<AllTransaction>> groupedTransactions = {};

    for (var transaction in _fetchedItems) {
      final monthKey =
          '${transaction.createdAt.year}-${transaction.createdAt.month}';
      groupedTransactions.putIfAbsent(monthKey, () => []);
      groupedTransactions[monthKey]!.add(transaction);
    }

    _monthlySummaries.clear();

    groupedTransactions.forEach((key, transactions) {
      transactions.sort((a, b) => b.createdAt.compareTo(a.createdAt));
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
    });

    // newest month first
    _monthlySummaries.sort((a, b) => b.month.compareTo(a.month));

    // pick most recent month as default if current selection not in summaries
    if (_monthlySummaries.isNotEmpty &&
        !_monthlySummaries.any((s) =>
            s.month.year == _selectedMonth.year &&
            s.month.month == _selectedMonth.month)) {
      _selectedMonth = _monthlySummaries.first.month;
    }
  }

  // void _loadPage() {
  //   if (_pagedItems.length >= _allItems.length) return;
  //   final start = _page * _pageSize;
  //   final end = (start + _pageSize).clamp(0, _allItems.length);
  //   _pagedItems.addAll(_allItems.sublist(start, end));
  //   _page++;
  //   notifyListeners();
  // }

  void _loadPage() {
    // nothing to load
    if (_allItems.isEmpty) return;

    final start = _page * _pageSize;
    if (start >= _allItems.length) return; // guard against out-of-range

    final end = (start + _pageSize).clamp(0, _allItems.length);
    _pagedItems.addAll(_allItems.sublist(start, end));
    _page++;
    notifyListeners();
  }

  // Apply month filter WITHOUT overwriting the master fetched list
  void _applyMonthFilter(DateTime monthDate) {
    print(
        'Filtering for month: ${monthDate.month}/${monthDate.year}, _fetchedItems length: ${_fetchedItems.length}');
    final monthTransactions = _fetchedItems.where((transaction) {
      final d = transaction.createdAt;
      print(
          'Checking transaction: ${d}, month match: ${d.month == monthDate.month && d.year == monthDate.year}');
      return d.year == monthDate.year && d.month == monthDate.month;
    }).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    _allItems = monthTransactions;
    print('Filtered transactions count: ${monthTransactions.length}');
  }

  void filterByMonth(int month, int year) {
    final selectedDate = DateTime(year, month);
    _selectedMonth = selectedDate;
    _isMonthSelectorOpen = false;
    _page = 0;
    _pagedItems.clear();
    _searchTerm = "";
    searchController.clear();

    _applyMonthFilter(_selectedMonth);
    _loadPage();
    notifyListeners();
  }

  void filterByTimeFrame(DateTime startDate, DateTime endDate) {
    _page = 0;
    _pagedItems.clear();
    _searchTerm = "";
    searchController.clear();

    final filtered = _fetchedItems.where((transaction) {
      final transactionDate = transaction.createdAt;
      return !transactionDate.isBefore(startDate) &&
          !transactionDate.isAfter(endDate);
    }).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

    _allItems = filtered;
    _loadPage();
    notifyListeners();
  }

  // Reset filters and show all transactions again
  void resetFilters() {
    _page = 0;
    _pagedItems.clear();
    _searchTerm = "";
    searchController.clear();
    _selectedMonth = DateTime.now();

    // Restore display list to fetched items
    _allItems = List<AllTransaction>.from(_fetchedItems);
    _loadPage();
    notifyListeners();
  }

  @override
  void dispose() {
    searchController.dispose();
    _debounce?.cancel();
    super.dispose();
  }
}
