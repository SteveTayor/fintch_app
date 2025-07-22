import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../services/api/models/investment/get_all_lenda_investment_response.dart";
import "../model/investment_item_model.dart";
import "investment_provider.dart";

final batchedLendaInvestmentProvider = StateNotifierProvider.autoDispose<
    BatchedInvestmentNotifier, AsyncValue<List<InvestmentOpportunity>>>((ref) {
  final notifier = BatchedInvestmentNotifier();
  ref.listen<AsyncValue<List<GetAllLendaInvestmentsPerUserResponse?>>>(
    lendaInvestmentRawProvider,
    (_, next) => notifier.updateRawData(next),
  );
  return notifier;
});

class BatchedInvestmentNotifier
    extends StateNotifier<AsyncValue<List<InvestmentOpportunity>>> {
  static const int _batchSize = 10;

  AsyncValue<List<GetAllLendaInvestmentsPerUserResponse?>> _asyncRawData =
      const AsyncLoading();

  int _currentIndex = 0;
  final List<InvestmentOpportunity> _batchedList = [];

  BatchedInvestmentNotifier() : super(const AsyncLoading());

  void updateRawData(
      AsyncValue<List<GetAllLendaInvestmentsPerUserResponse?>> newData) {
    _asyncRawData = newData;
    _currentIndex = 0;
    _batchedList.clear();
    if (newData is AsyncData) {
      _appendBatch(newData.value!);
    } else {
      state = const AsyncLoading();
    }
  }

  void _appendBatch(List<GetAllLendaInvestmentsPerUserResponse?> fullList) {
    final newItems = <InvestmentOpportunity>[];

    while (_currentIndex < fullList.length && newItems.length < _batchSize) {
      final item = fullList[_currentIndex];
      if (item != null) {
        newItems.add(
          InvestmentOpportunity(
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

    state = AsyncData([..._batchedList]);
  }

  bool get canLoadMore =>
      _asyncRawData is AsyncData &&
      _currentIndex <
          (_asyncRawData
                  as AsyncData<List<GetAllLendaInvestmentsPerUserResponse?>>)
              .value
              .length;

  void loadMoreIfNeeded(int index) {
    final currentList = state.value ?? [];
    if (canLoadMore && index >= currentList.length - 1) {
      _appendBatch((_asyncRawData as AsyncData).value);
    }
  }
}
