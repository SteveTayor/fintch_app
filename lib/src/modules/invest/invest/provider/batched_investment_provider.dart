import "dart:developer";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../services/api/models/investment/get_all_lenda_investment_response.dart";
import "../model/investment_item_model.dart";
import "investment_provider.dart";

final batchedLendaInvestmentProvider = StateNotifierProvider.autoDispose<
    BatchedInvestmentNotifier, AsyncValue<List<InvestmentOpportunity>>>((ref) {
  final notifier = BatchedInvestmentNotifier(ref);
  ref.listen<AsyncValue<List<GetAllLendaInvestmentsPerUserResponse>>>(
    lendaInvestmentRawProvider,
    (previous, next) => notifier.updateRawData(next),
    fireImmediately: true, // ← add this
  );
  return notifier;
});

class BatchedInvestmentNotifier
    extends StateNotifier<AsyncValue<List<InvestmentOpportunity>>> {
  static const int _batchSize = 10;
  Ref _ref;

  AsyncValue<List<GetAllLendaInvestmentsPerUserResponse?>> _asyncRawData =
      const AsyncLoading();

  int _currentIndex = 0;
  final List<InvestmentOpportunity> _batchedList = [];

  BatchedInvestmentNotifier(this._ref) : super(const AsyncLoading());

  void updateRawData(
      AsyncValue<List<GetAllLendaInvestmentsPerUserResponse?>> newData) {
    log('Updating raw data with state: $newData');
    _asyncRawData = newData;
    _currentIndex = 0;
    _batchedList.clear();
    if (newData is AsyncData) {
      final fullList = newData.value ?? [];
      log('Processing ${fullList.length} items');
      _appendBatch(fullList);
    } else if (newData is AsyncError) {
      log('Error received: ${newData.error}');
      state = newData as AsyncValue<
          List<InvestmentOpportunity>>; // Propagate the error state
    } else {
      state = const AsyncLoading();
    }
  }

  void _appendBatch(List<GetAllLendaInvestmentsPerUserResponse?> fullList) {
    log('Appending batch, currentIndex: $_currentIndex, fullList length: ${fullList.length}');
    final newItems = <InvestmentOpportunity>[];

    while (_currentIndex < fullList.length && newItems.length < _batchSize) {
      final item = fullList[_currentIndex];
      if (item != null) {
        newItems.add(
          InvestmentOpportunity(
            rawData: item,
            id: item.id ?? "",
            title: item.investmentType ?? "",
            amount: '₦${item.investmentAmount?.toStringAsFixed(2) ?? '0.00'}',
            time: item.createdAt?.toIso8601String() ?? "",
            type: item.investmentType ?? "Trade Lenda",
            status: item.investmentStatus ?? '',
          ),
        );
      }
      _currentIndex++;
    }

    _batchedList.addAll(newItems);

    _batchedList.sort((a, b) {
      if (a.status.toLowerCase() == "active" &&
          b.status.toLowerCase() != "active") return -1;
      if (a.status.toLowerCase() != "active" &&
          b.status.toLowerCase() == "active") return 1;
      return 0;
    });

    log('Batch appended, new state length: ${_batchedList.length}');
    state = AsyncData([..._batchedList]);
  }

  bool get canLoadMore =>
      _asyncRawData is AsyncData &&
      _currentIndex < (_asyncRawData).value!.length;

  void loadMoreIfNeeded(int index) {
    final currentList = state.value ?? [];
    if (canLoadMore && index >= currentList.length - 1) {
      _appendBatch((_asyncRawData as AsyncData).value);
    }
  }

  Future<void> refreshBatchedInvestments() async {
    log('🔄 Refreshing batched investments…');
    // This invalidates the cache and re‑runs the FutureProvider
    final freshList = await _ref.refresh(lendaInvestmentRawProvider.future);
    log('🔄 Raw list refetched: ${freshList.length} items');
    // (No need to call updateRawData manually — your listener with fireImmediately will pick up the new AsyncData.)
  }
}
