import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/components/buttons/app_outlined_button.dart";
import "../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../services/api/models/transfer/get_alltransactions_response.dart";
import "../../../../services/api/models/transfer/get_transfer_transaction_history_response.dart";
import "../../../../services/api/models/transfer/transfer_request.dart";
import "../../../invest/payment_summary/views/components/summary_key_value.dart";

import "../provider/transaction_reciept_provider.dart";
import "../state/transaction_receipt_state.dart";

class TransactionDetailsScreen extends ConsumerStatefulWidget {
  static const routeName = "/transaction_receipt";

  final AllTransaction? transaction;
  final TransferRequest? transferReq;

  const TransactionDetailsScreen._({
    this.transaction,
    this.transferReq,
    Key? key,
  }) : super(key: key);

  /// Use this constructor when navigating from history
  factory TransactionDetailsScreen.fromTransaction(
    AllTransaction transaction,
  ) {
    return TransactionDetailsScreen._(transaction: transaction);
  }

  /// Use this constructor when navigating after making a transfer
  factory TransactionDetailsScreen.fromRequest(TransferRequest req) {
    return TransactionDetailsScreen._(transferReq: req);
  }

  @override
  ConsumerState<TransactionDetailsScreen> createState() =>
      _TransactionDetailsScreenState();
}

class _TransactionDetailsScreenState
    extends ConsumerState<TransactionDetailsScreen> {
  bool _initialized = false;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_initialized) {
      _initialized = true;
      Future.microtask(() {
        final notifier = ref.read(transactionReceiptProvider);

        if (widget.transaction != null) {
          notifier.initializeData(transaction: widget.transaction!);
          print(
              "✅ Initialized from widget.transaction: ${widget.transaction!.transactionRef}");
        } else if (widget.transferReq != null) {
          notifier.initializeData(transferRequest: widget.transferReq!);
          print(
              "✅ Initialized from widget.transferReq: ${widget.transferReq!.reference}");
        } else {
          print("⚠️ Both widget.transaction and widget.transferReq are null!");
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.watch(transactionReceiptProvider);
    print(
        "🧾 UI State: ${notifier.state.amount}, ${notifier.state.statusText}, ${notifier.state.reference}");

    final state = notifier.state;
    final provider = ref.read(transactionReceiptProvider.notifier);

    return InactivityWrapper(
      child: AppScaffold(
        canPop: false,
        onPopInvokedWithResult: (_, __) => provider.navigateToDashboard(),
        appBar: _buildAppBar(context, ref),
        body: Stack(
          children: [
            _buildBody(context, ref, state),

            // Loading overlay
            // if (notifier.isLoading)
            //   ColoredBox(
            //     color: Colors.black.withOpacity(0.3),
            //     child: const Center(
            //       child: Card(
            //         child: Padding(
            //           padding: EdgeInsets.all(20),
            //           child: Column(
            //             mainAxisSize: MainAxisSize.min,
            //             children: [
            //               CircularProgressIndicator(),
            //               SizedBox(height: 16),
            //               Text(
            //                 "Loading...",
            //                 style: TextStyle(
            //                   fontSize: 16,
            //                   fontWeight: FontWeight.w500,
            //                 ),
            //               ),
            //             ],
            //           ),
            //         ),
            //       ),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context, WidgetRef ref) {
    return AppBar(
      centerTitle: true,
      title: const Text(
        "Transaction Receipt",
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(10),
        child: Divider(),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 8),
          child: IconButton(
            onPressed: () => ref
                .read(transactionReceiptProvider.notifier)
                .onSupportPressed(),
            icon: AppSvgImage(
              AppAssets.supportIcon,
              color: AppColors.black,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    TransactionReceiptState state,
  ) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        const SizedBox(height: 16),
        _buildTransactionSummaryCard(context, state),
        const SizedBox(height: 8),
        _buildTransactionDetails(context, ref, state),
        const SizedBox(height: 8),
        _buildMoreActionsCard(context, ref),
        const SizedBox(height: 50),
      ],
    );
  }

  Widget _buildTransactionSummaryCard(
    BuildContext context,
    TransactionReceiptState state,
  ) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFD9DBE9)),
              color: const Color(0xFFD9DBE9).withOpacity(0.5),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  if (state.beneficiaryName != "—")
                    Text(
                      "${(state.remark.toLowerCase().contains("bill payment") || state.remark.toLowerCase().contains("cable") || state.remark.toLowerCase().contains("data bundle purchase") || state.remark.toLowerCase().contains("airtime")) ? "" : "Transfer to"}  ${state.beneficiaryName.toUpperCase()}",
                      style: context.textTheme.bodyLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  const SizedBox(height: 12),
                  Text(
                    "${state.isCredit ? '+' : '-'} ₦${state.amount.formatMoney}",
                    style: context.textTheme.headlineMedium?.copyWith(
                      color: const Color(0xFF054B99),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    state.statusText,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: _getStatusColor(state.statusText),
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
        const Divider(),
        SummaryKeyValue(
          "Amount",
          "₦${state.amount.formatMoney}",
          fontSize: context.textTheme.bodySmall?.fontSize,
        ),
        SummaryKeyValue(
          "Fee",
          "₦${(state.remark.toLowerCase().contains("bill payment") || state.remark.toLowerCase().contains("cable") || state.remark.toLowerCase().contains("data bundle purchase") || state.remark.toLowerCase().contains("airtime")) ? 0.00 : state.transactionFee ?? 10.00}",
          fontSize: context.textTheme.bodySmall?.fontSize,
        ),
        const Divider(),
      ],
    );
  }

  Widget _buildTransactionDetails(
    BuildContext context,
    WidgetRef ref,
    TransactionReceiptState state,
  ) {
    const keyColor = Color(0xFF6E7191);
    String maskAccountNumber(String accountNumber) {
      String last4 = accountNumber.substring(accountNumber.length - 4);
      String masked = "*" * (accountNumber.length - 4);
      return masked + last4;
    }

    bool isBillPayment(String remark) {
      final lower = remark.toLowerCase();
      return lower.contains("bill payment") ||
          (lower.contains("cable") ||
              lower.contains("data bundle purchase") ||
              lower.contains("airtime"));
    }

    return Column(
      children: [
        if (!isBillPayment(state.remark))
          SummaryKeyValue(
            "Transaction Type",
            state.transactionType,
            keyColor: keyColor,
          ),
        const SizedBox(height: 8),
        if (!(state.beneficiaryName == "false" &&
            state.beneficiaryBank == "false")) ...[
          if (state.beneficiaryName != "—" && !isBillPayment(state.remark)) ...[
            SummaryKeyValue(
              "Beneficiary Name",
              state.beneficiaryName,
              keyColor: keyColor,
            ),
            const SizedBox(height: 8),
          ],
          if (state.beneficiaryBank != "—" && !isBillPayment(state.remark)) ...[
            SummaryKeyValue(
              "Beneficiary Bank",
              state.beneficiaryBank,
              keyColor: keyColor,
            ),
            const SizedBox(height: 8),
          ],
        ],
        if (state.beneficiaryAccount != "—" &&
            !isBillPayment(state.remark)) ...[
          SummaryKeyValue(
            "Beneficiary Account",
            maskAccountNumber(state.beneficiaryAccount),
            keyColor: keyColor,
          ),
          const SizedBox(height: 8),
        ],
        const SizedBox(height: 8),
        if (state.remark.toLowerCase().contains("bill payment")) ...[
          const SizedBox(height: 8),
          if (state.utilityMeterNumber != "" &&
              state.utilityMeterNumber != null)
            SummaryKeyValue(
              "Meter Number",
              state.utilityMeterNumber ?? "",
              keyColor: keyColor,
            ),
          const SizedBox(height: 8),
          if (state.utilityUnit != "" && state.utilityUnit != null)
            SummaryKeyValue(
              "Units",
              "${state.utilityUnit}",
              keyColor: keyColor,
            ),
          const SizedBox(height: 8),
          if (state.utilityToken != "" && state.utilityToken != null)
            SummaryKeyValue(
              "Token",
              state.utilityToken ?? "",
              keyColor: keyColor,
            ),
          const SizedBox(height: 8),
        ],
        SummaryKeyValue(
          "Remark",
          state.remark,
          keyColor: keyColor,
        ),
        const SizedBox(height: 8),
        SummaryKeyValue(
          "Transaction Date",
          state.transactionDate.formatDateForUser,
          keyColor: keyColor,
        ),
        const SizedBox(height: 8),
        _buildTransactionNumberRow(context, ref, state.reference),
      ],
    );
  }

  Widget _buildTransactionNumberRow(
    BuildContext context,
    WidgetRef ref,
    String reference,
  ) {
    return Row(
      children: [
        Expanded(
          child: SummaryKeyValue(
            "Transaction Number",
            reference,
            keyColor: const Color(0xFF6E7191),
          ),
        ),
        InkWell(
          onTap: () => ref
              .read(transactionReceiptProvider.notifier)
              .copyToClipboard(reference),
          borderRadius: BorderRadius.circular(4),
          child: const Padding(
            padding: EdgeInsets.all(4),
            child: Icon(
              Icons.copy,
              size: 16,
              color: Color(0xFF054B99),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMoreActionsCard(BuildContext context, WidgetRef ref) {
    final notifier = ref.watch(transactionReceiptProvider);

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFD9DBE9)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "More Actions",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: notifier.isLoading
                        ? null
                        : () => ref
                            .read(transactionReceiptProvider.notifier)
                            .onSupportPressed(),
                    style: OutlinedButton.styleFrom(
                      shape: const StadiumBorder(),
                      textStyle: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.info_outline, color: Colors.red),
                        SizedBox(width: 12),
                        Flexible(child: Text("Report an issue")),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: notifier.isLoading
                        ? null
                        : () => ref
                            .read(transactionReceiptProvider.notifier)
                            .shareReceiptAsImage(),
                    // onPressed: notifier.isLoading
                    //     ? null
                    //     : () => ref
                    //         .read(transactionReceiptProvider.notifier)
                    //         .shareReceipt(),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: const Color(0xFF054B99),
                      shape: const StadiumBorder(),
                      textStyle: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    label: Text(
                      notifier.isLoading ? "Loading..." : "Share Receipt",
                    ),
                    icon: notifier.isLoading
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          )
                        : Transform.flip(
                            flipX: true,
                            child: const Icon(
                              Icons.reply_rounded,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                  ),
                ),
              ],
            ),
            // if (notifier.isUtilityTransaction) const SizedBox(height: 12),
            // if (notifier.isUtilityTransaction)
            //   SizedBox(
            //     width: double.infinity,
            //     child: ElevatedButton.icon(
            //       icon: const Icon(Icons.qr_code),
            //       label: const Text("Get Utility Token"),
            //       style: ElevatedButton.styleFrom(
            //         foregroundColor: Colors.white,
            //         backgroundColor: const Color(0xFF054B99),
            //         shape: const StadiumBorder(),
            //       ),
            //       onPressed: () => notifier.fetchUtilityToken(context),
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "successful":
      case "completed":
        return Colors.green;
      case "pending":
        return Colors.orange;
      case "failed":
      case "declined":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
