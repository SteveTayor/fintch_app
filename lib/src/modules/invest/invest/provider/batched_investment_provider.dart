import "dart:developer";

import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../services/api/models/investment/get_all_lenda_investment_response.dart";
import "../model/investment_item_model.dart";
import "investment_provider.dart";

final batchedLendaInvestmentProvider = StateNotifierProvider<
    BatchedInvestmentNotifier, AsyncValue<List<InvestmentOpportunity>>>(
  (ref) {
    final notifier = BatchedInvestmentNotifier(ref);

    // Listen to the raw provider and forward the states properly.
    ref.listen<AsyncValue<List<GetAllLendaInvestmentsPerUserResponse>>>(
      lendaInvestmentRawProvider,
      (previous, next) => notifier.updateRawData(next),
      fireImmediately: true,
    );

    return notifier;
  },
);

class BatchedInvestmentNotifier
    extends StateNotifier<AsyncValue<List<InvestmentOpportunity>>> {
  static const int _batchSize = 10;
  final Ref _ref;

  AsyncValue<List<GetAllLendaInvestmentsPerUserResponse?>> _asyncRawData =
      const AsyncLoading();

  int _currentIndex = 0;
  final List<InvestmentOpportunity> _batchedList = [];

  BatchedInvestmentNotifier(this._ref) : super(const AsyncLoading());

  /// Called from the ref.listen above whenever the raw provider changes.
  void updateRawData(
      AsyncValue<List<GetAllLendaInvestmentsPerUserResponse?>> newData) {
    log('BatchedNotifier.updateRawData - newData: $newData');
    _asyncRawData = newData;
    _currentIndex = 0;
    _batchedList.clear();

    if (newData is AsyncData) {
      final fullList = newData.value ?? [];
      if (fullList.isEmpty) {
        // Convert empty raw list into an empty batched state (so UI shows empty state).
        state = const AsyncData(<InvestmentOpportunity>[]);
      } else {
        _appendBatch(fullList);
      }
    } else if (newData is AsyncError) {
      // Convert the raw error into a batched error so UI can show error/try again.
      state = AsyncError(newData.error.toString(), newData.stackTrace!);
    } else {
      // Raw provider is loading — reflect that in the batched state.
      state = const AsyncLoading();
    }
  }

  void _appendBatch(List<GetAllLendaInvestmentsPerUserResponse?> fullList) {
    log('Appending batch (currentIndex=$_currentIndex, fullList length=${fullList.length})');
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

    // Keep active ones first
    _batchedList.sort((a, b) {
      if (a.status.toLowerCase() == "active" &&
          b.status.toLowerCase() != "active") return -1;
      if (a.status.toLowerCase() != "active" &&
          b.status.toLowerCase() == "active") return 1;
      return 0;
    });

    log('Batch appended, new state length: ${_batchedList.length}');
    state = AsyncData(List<InvestmentOpportunity>.from(_batchedList));
  }

  bool get canLoadMore {
    if (_asyncRawData is AsyncData) {
      final list = (_asyncRawData as AsyncData).value ?? [];
      return _currentIndex < list.length;
    }
    return false;
  }

  void loadMoreIfNeeded(int index) {
    final currentList = state.value ?? [];
    if (canLoadMore && index >= currentList.length - 1) {
      _appendBatch((_asyncRawData as AsyncData).value ?? []);
    }
  }

  Future<void> refreshBatchedInvestments() async {
    log('🔄 Refreshing batched investments…');
    try {
      // Refresh the raw provider. If it errors, catch below and convert to AsyncError.
      final freshList = await _ref.refresh(lendaInvestmentRawProvider.future);
      log('🔄 Raw list refetched: ${freshList.length} items');
      // The ref.listen above will receive this new AsyncData and call updateRawData.
    } catch (e, st) {
      log('🔴 refreshBatchedInvestments failed: $e');
      // Make sure UI doesn't stay in loading — expose the error.
      state = AsyncError(e, st);
    }
  }
}
