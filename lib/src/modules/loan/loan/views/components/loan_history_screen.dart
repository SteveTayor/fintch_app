import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import "../../providers/loan_history_provider.dart";
import "loan_historyList.dart";
import "loan_history_appbar.dart";

class LoanHistoryScreen extends ConsumerStatefulWidget {
  static const routeName = '/loan_history';
  const LoanHistoryScreen({super.key});

  @override
  ConsumerState<LoanHistoryScreen> createState() => _LoanHistoryScreenState();
}

class _LoanHistoryScreenState extends ConsumerState<LoanHistoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(loanHistoryProvider.notifier).loadLoanHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: LoanHistoryAppBar(),
      body: LoanHistoryList(),
    );
  }
}
