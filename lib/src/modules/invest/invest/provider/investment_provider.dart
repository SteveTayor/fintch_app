import "dart:developer";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/investment/get_all_lenda_investment_response.dart"; // Correct model for list
import "../../../../services/api/models/investment/get_single_investment_response.dart"; // For single ID
import "../model/investment_item_model.dart";

final lendaInvestmentProvider = StateNotifierProvider<LendaInvestmentNotifier,
    AsyncValue<List<InvestmentOpportunity>>>((ref) {
  return LendaInvestmentNotifier(ref, ref.watch(apiServiceProvider));
});

final selectedInvestmentProvider =
    StateProvider<GetSingleInvestmentResponse?>((ref) {
  return null; // Initially no selection
});

final investmentDetailsProvider =
    FutureProvider.family<GetSingleInvestmentResponse?, String?>(
        (ref, id) async {
  if (id == null) {
    // Fallback to selectedInvestmentProvider if no ID is provided
    final selected = ref.watch(selectedInvestmentProvider);
    if (selected != null) return selected;
    debugPrint("No investment ID or selected investment available");
  }
  final apiService = ref.watch(apiServiceProvider);
  return apiService.getSingleInvestment(id!);
});

class LendaInvestmentNotifier
    extends StateNotifier<AsyncValue<List<InvestmentOpportunity>>> {
  final Ref ref;
  final ApiService _api;

  LendaInvestmentNotifier(this.ref, this._api) : super(const AsyncLoading()) {
    _fetchInvestments();
  }

  List<GetAllLendaInvestmentsPerUserResponse?> get rawInvestments =>
      ref.read(lendaInvestmentRawProvider).maybeWhen(
            data: (data) => data,
            orElse: () => [],
          );

  Future<void> _fetchInvestments() async {
    try {
      final response = await _api.getAllLendwithInvestmentForUser();
      final data = response.map((item) {
        return InvestmentOpportunity(
          id: item.id ?? "",
          title: item.investmentType ?? "",
          amount: '₦${item.investmentAmount?.toStringAsFixed(2) ?? '0.00'}',
          time: item.createdAt?.toIso8601String() ?? "",
          type: item.investmentType ?? "Trade Lenda",
          status: item.investmentStatus ?? '',
          rawData: item,
        );
      }).toList();
      state = AsyncData(data);
    } catch (e, st) {
      log("Failed to fetch Lenda investments", error: e, stackTrace: st);
      showError("Unable to load investments. Please try again.");
      state = AsyncError(e, st);
    }
  }

  Future<void> refresh() async => _fetchInvestments();
}

final lendaInvestmentRawProvider =
    FutureProvider<List<GetAllLendaInvestmentsPerUserResponse>>((ref) async {
  final api = ref.watch(apiServiceProvider);
  int retryCount = 0;
  const maxRetries = 3;
  const retryDelay = Duration(seconds: 5);

  while (retryCount < maxRetries) {
    try {
      log('Attempting to fetch raw investments (Attempt $retryCount)');
      final response = await api.getAllLendwithInvestmentForUser().timeout(
        const Duration(seconds: 30),
        onTimeout: () {
          debugPrint('API call timed out after 30 seconds');
          return [];
        },
      );
      log('Raw investment data fetched: ${response.length} items');
      return response;
    } catch (e, st) {
      log('Error fetching raw investments (Attempt $retryCount)',
          error: e, stackTrace: st);
      if (retryCount == maxRetries - 1) throw e;
      await Future.delayed(retryDelay);
      retryCount++;
    }
  }
  debugPrint('Max retries reached for fetching investments');
  return [];
});

// import 'dart:developer';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../../services/api/api_service.dart';
// import '../../../../services/api/models/investment/get_all_lenda_investment_response.dart';
// import '../../../../services/api/models/investment/get_single_investment_response.dart';
// import '../model/investment_item_model.dart';
// import '../../../../reuseable/utils/show_error.dart';

// // Main provider for the batched list
// final investmentListProvider = StateNotifierProvider<InvestmentNotifier,
//     AsyncValue<List<InvestmentOpportunity>>>(
//   (ref) => InvestmentNotifier(ref, ref.watch(apiServiceProvider)),
// );

// // Provider to hold selected single investment
// final selectedInvestmentProvider =
//     StateProvider<GetSingleInvestmentResponse?>((ref) => null);

// // FutureProvider to fetch (or reuse) a single investment by ID
// final investmentDetailsProvider =
//     FutureProvider.family<GetSingleInvestmentResponse?, String?>(
//   (ref, id) async {
//     if (id == null) {
//       final selected = ref.watch(selectedInvestmentProvider);
//       if (selected != null) return selected;
//       throw Exception('No investment ID or selected investment available');
//     }
//     final api = ref.watch(apiServiceProvider);
//     return api.getSingleInvestment(id);
//   },
// );

// // StateNotifier to manage list fetching, batching, and refreshing
// class InvestmentNotifier
//     extends StateNotifier<AsyncValue<List<InvestmentOpportunity>>> {
//   final Ref ref;
//   final ApiService _api;
//   static const int _batchSize = 10;

//   // Raw fetched data storage
//   List<GetAllLendaInvestmentsPerUserResponse> _rawList = [];
//   int _currentIndex = 0;
//   final List<InvestmentOpportunity> _batchedList = [];

//   InvestmentNotifier(this.ref, this._api) : super(const AsyncLoading()) {
//     _initialize();
//   }

//   Future<void> _initialize() async {
//     try {
//       final response = await _api.getAllLendwithInvestmentForUser();
//       _rawList = response;
//       _currentIndex = 0;
//       _batchedList.clear();
//       _appendBatch();
//     } catch (e, st) {
//       log('Failed to initialize investments', error: e, stackTrace: st);
//       showError('Unable to load investments. Please try again.');
//       state = AsyncError(e, st);
//     }
//   }

//   void _appendBatch() {
//     final newItems = <InvestmentOpportunity>[];
//     while (_currentIndex < _rawList.length && newItems.length < _batchSize) {
//       final item = _rawList[_currentIndex];
//       newItems.add(_toOpportunity(item));
//       _currentIndex++;
//     }
//     _batchedList.addAll(newItems);
//     // Sort active first
//     _batchedList.sort((a, b) {
//       final aAct = a.status.toLowerCase() == 'active';
//       final bAct = b.status.toLowerCase() == 'active';
//       return (aAct == bAct) ? 0 : (aAct ? -1 : 1);
//     });
//     state = AsyncData(List.unmodifiable(_batchedList));
//   }

//   bool get canLoadMore => _currentIndex < _rawList.length;

//   void loadMore() {
//     if (canLoadMore) {
//       _appendBatch();
//     } else {
//       log('No more items to load');
//     }
//   }

//   Future<void> refresh() async {
//     state = const AsyncLoading();
//     try {
//       final response = await _api.getAllLendwithInvestmentForUser();
//       _rawList = response;
//       _currentIndex = 0;
//       _batchedList.clear();
//       _appendBatch();
//     } catch (e, st) {
//       log('Failed to refresh investments', error: e, stackTrace: st);
//       showError('Unable to refresh investments. Please try again.');
//       state = AsyncError(e, st);
//     }
//   }

//   InvestmentOpportunity _toOpportunity(
//       GetAllLendaInvestmentsPerUserResponse item) {
//     if (item.id == null ||
//         item.investmentType == null ||
//         item.investmentAmount == null) {
//       log('Invalid investment data: $item');
//       return InvestmentOpportunity(
//         id: item.id ?? 'unknown',
//         title: item.investmentType ?? 'Unknown Type',
//         amount: '₦0.00',
//         time: item.createdAt?.toIso8601String() ?? '',
//         type: item.investmentType ?? 'Trade Lenda',
//         status: item.investmentStatus ?? '',
//         rawData: item,
//       );
//     }
//     return InvestmentOpportunity(
//       id: item.id!,
//       title: item.investmentType!,
//       amount: '₦${item.investmentAmount!.toStringAsFixed(2)}',
//       time: item.createdAt?.toIso8601String() ?? '',
//       type: item.investmentType!,
//       status: item.investmentStatus ?? '',
//       rawData: item,
//     );
//   }
// }
