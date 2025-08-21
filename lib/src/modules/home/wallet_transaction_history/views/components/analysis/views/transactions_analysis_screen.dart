import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../../../services/inactivity/inactivity_service.dart";
import "../components/transaction_anaalysis_appbar.dart";
import "../components/transactions_analysis_layout.dart";
import "../provider/transaction_analysis_provider.dart";

class TransactionAnalysisScreen extends ConsumerStatefulWidget {
  static const routeName = "/transaction_analysis";
  const TransactionAnalysisScreen({super.key});

  @override
  ConsumerState<TransactionAnalysisScreen> createState() =>
      _TransactionAnalysisScreenState();
}

class _TransactionAnalysisScreenState
    extends ConsumerState<TransactionAnalysisScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(transactionAnalysisProvider.notifier).loadAnalysisData(),
    );
  }

  @override
  void dispose() {
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return InactivityWrapper(
      child: AppScaffold(
        appBar: TransactionAnalysisAppBar(),
        body: TransactionAnalysisBody(),
      ),
    );
  }
}
