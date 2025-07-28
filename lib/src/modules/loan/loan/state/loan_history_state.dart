import "../../../../services/api/models/loan/loan_record_model.dart";

class LoanHistoryState {
  final List<LoanRecordModel> items;
  final List<LoanRecordModel> filteredItems;
  final String searchTerm;
  final bool isLoading;
  final bool hasLoadedOnce;
  final bool hasMore;

  const LoanHistoryState({
    this.items = const [],
    this.filteredItems = const [],
    this.searchTerm = "",
    this.isLoading = false,
    this.hasLoadedOnce = false,
    this.hasMore = false,
  });

  LoanHistoryState copyWith({
    List<LoanRecordModel>? items,
    List<LoanRecordModel>? filteredItems,
    String? searchTerm,
    bool? isLoading,
    bool? hasLoadedOnce,
    bool? hasMore,
  }) {
    return LoanHistoryState(
      items: items ?? this.items,
      filteredItems: filteredItems ?? this.filteredItems,
      searchTerm: searchTerm ?? this.searchTerm,
      isLoading: isLoading ?? this.isLoading,
      hasLoadedOnce: hasLoadedOnce ?? this.hasLoadedOnce,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
