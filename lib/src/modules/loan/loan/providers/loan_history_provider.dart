import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../services/api/api_service.dart";
import '../../../../services/api/models/loan/loan_record_model.dart';
import '../../../../reuseable/providers/global_provider.dart';
import "../../../../services/api/models/transfer/get_transfer_transaction_history_response.dart";
import "../state/loan_history_state.dart";

final loanHistoryProvider =
    StateNotifierProvider<LoanHistoryNotifier, LoanHistoryState>((ref) {
  return LoanHistoryNotifier(ref, ref.read(apiServiceProvider));
});

class LoanHistoryNotifier extends StateNotifier<LoanHistoryState> {
  final Ref _ref;
  final ApiService _service;

  LoanHistoryNotifier(this._ref, this._service)
      : super(const LoanHistoryState());

  List<LoanRecordModel> get items => state.items;
  List<LoanRecordModel> get filteredItems => state.filteredItems;
  bool get isLoading => state.isLoading;
  String get searchTerm => state.searchTerm;
  bool get hasLoadedOnce => state.hasLoadedOnce;
  // Pagination
  int page = 0;
  final int pageSize = 20;
  //  List<TransferTransaction> transactionItems = [];

  /// to load the first page of transactions.
  Future<void> loadTransactions() async {
    page = 0;
    items.clear();
    await loadLoanHistory();
  }

  final searchController = TextEditingController();

  Future<void> loadLoanHistory() async {
    state = state.copyWith(isLoading: true);

    try {
      //  showLoading("Loading transactions...");
      // final transactionHistoryItems =
      //     await _service.getTransferTransactionHistory(
      //   page: page,
      //   limit: pageSize,
      // );
      // transactionItems.addAll(transactionHistoryItems.transaction);
      // cancelLoading();
      await _ref.read(globalProvider.notifier).getLoans();
      final fetchedLoans = _ref.read(globalProvider).loans.value ?? [];

      state = state.copyWith(
        items: fetchedLoans,
        filteredItems: fetchedLoans,
        isLoading: false,
        hasLoadedOnce: true,
      );
    } catch (_) {
      state = state.copyWith(isLoading: false);
    }
  }

  void onSearchChanged(String query) {
    state = state.copyWith(searchTerm: query);

    final search = query.toLowerCase();
    final result = state.items.where((item) {
      return item.reason.toLowerCase().contains(search) ||
          item.approvalStatus.toLowerCase().contains(search) ||
          item.status.toLowerCase().contains(search);
    }).toList();
    state = state.copyWith(filteredItems: result);
  }

  void onClearSearch() {
    searchController.clear();
    state = state.copyWith(searchTerm: '', filteredItems: state.items);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  List<LoanRecordModel> filter(List<LoanRecordModel> items, String term) {
    if (term.isEmpty) return items;
    final lowerTerm = term.toLowerCase();
    return items.where((loan) {
      return loan.reason.toLowerCase().contains(lowerTerm) ||
          loan.status.toLowerCase().contains(lowerTerm) ||
          loan.approvalStatus.toLowerCase().contains(lowerTerm);
    }).toList();
  }

  void onSupportPressed() {}
}
