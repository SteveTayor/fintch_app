import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/app_assets.dart";
import "../../../../configs/route_config.dart";
import "../../../../configs/theme/app_colors.dart";
import "../../../../reuseable/components/app_scaffold.dart";
import "../../../../reuseable/components/app_svg_image.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/extensions/date_time_extension.dart";
import "../../../../reuseable/utils/extensions/string_extension.dart";
import "../../../../services/api/models/transfer/get_transfer_transaction_history_response.dart";
import "../../../../services/api/models/transfer/transfer_request.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../invest/payment_summary/views/components/summary_key_value.dart";

// class TransactionReceiptScreen extends StatelessWidget {
//   static const routeName = "/transaction_receipt";

//   final TransferTransaction? transaction;
//   final TransferRequest? transferReq;

//   const TransactionReceiptScreen._({
//     this.transaction,
//     this.transferReq,
//     super.key,
//   });

//   /// Use this constructor when navigating from history
//   factory TransactionReceiptScreen.fromTransaction(
//       TransferTransaction transaction) {
//     return TransactionReceiptScreen._(transaction: transaction);
//   }

//   /// Use this constructor when navigating after making a transfer
//   factory TransactionReceiptScreen.fromRequest(TransferRequest req) {
//     return TransactionReceiptScreen._(transferReq: req);
//   }
//   @override
//   Widget build(BuildContext context) {
//     final bool isHistory = transaction != null;

//     // Amount and credit/debit logic
//     final amountStr = isHistory
//         ? (transaction!.credit != null && transaction!.credit!.isNotEmpty
//             ? transaction!.credit!
//             : (transaction!.debit ?? '0.00'))
//         : transferReq!.amount;
//     final isCredit = isHistory
//         ? (transaction!.credit != null && transaction!.credit!.isNotEmpty)
//         : false;

//     // Common fields
//     final reference =
//         isHistory ? transaction!.transactionRef : transferReq!.reference;
//     final date = isHistory ? transaction!.createdAt : DateTime.now();
//     final fromAccountName = isHistory
//         ? transaction!.fromAccountName?.toString() ?? '—'
//         : transferReq!.fromClient;
//     final toAccountName = isHistory
//         ? transaction!.toAccountName?.toString() ?? '—'
//         : transferReq!.toClient;

//     final statusText = isHistory ? transaction!.transactionStatus : 'Pending';
//     return AppScaffold(
//       canPop: false,
//       onPopInvokedWithResult: (_, __) => navigator.pushNamedAndRemoveUntil(
//         DashboardScreen.routeName,
//         (route) => false,
//       ),
//       appBar: AppBar(
//         centerTitle: true,
//         title: const Text(
//           "Transaction",
//           style: TextStyle(fontWeight: FontWeight.bold),
//         ),
//         bottom: const PreferredSize(
//           preferredSize: Size.fromHeight(10),
//           child: Divider(),
//         ),
//         actions: [
//           Padding(
//             padding: const EdgeInsets.only(right: 8),
//             child: IconButton(
//               onPressed: () {},
//               icon: AppSvgImage(
//                 AppAssets.supportIcon,
//                 color: AppColors.black,
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: ListView(
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(top: 16),
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 border: Border.all(color: const Color(0xFFD9DBE9)),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     Text(
//                       // "- ₦${transferRequest.amount.formatMoney}",
//                       "${isCredit ? '+' : '-'} ₦${amountStr.formatMoney}",

//                       style: context.textTheme.headlineMedium?.copyWith(
//                         color: const Color(0xFF054B99),
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Text(
//                       // "Successful",
//                       statusText,
//                       style: context.textTheme.bodySmall,
//                     ),
//                     SummaryKeyValue(
//                       "Amount",
//                       // "₦${transferRequest.amount.formatMoney}",
//                       "₦${amountStr.formatMoney}",
//                       fontSize: context.textTheme.bodySmall?.fontSize,
//                     ),
//                     SummaryKeyValue(
//                       "Fee",
//                       "₦0.00",
//                       fontSize: context.textTheme.bodySmall?.fontSize,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 8),
//             child: SummaryKeyValue(
//               "Transaction Type",
//               "${transaction.transactionType}",
//               keyColor: Color(0xFF6E7191),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             child: SummaryKeyValue(
//               "Beneficiary Name",
//               // transferRequest.toClient,
//               "${transaction.toAccountName}",
//               keyColor: const Color(0xFF6E7191),
//             ),
//           ),
//           SummaryKeyValue(
//             "Beneficiary Bank",
//             // transferRequest.toBank,
//             "${transaction.toBankName}",
//             keyColor: const Color(0xFF6E7191),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             child: SummaryKeyValue(
//               "Beneficiary Account",
//               // transferRequest.toAccount,
//               "${transaction.toAccountName}",
//               keyColor: const Color(0xFF6E7191),
//             ),
//           ),
//           SummaryKeyValue(
//             "Remark",
//             // transferRequest.remark,
//             "${transaction.narration}",
//             keyColor: const Color(0xFF6E7191),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 8),
//             child: SummaryKeyValue(
//               "Transaction Date",
//               DateTime.now().formatDateForUser,
//               keyColor: const Color(0xFF6E7191),
//             ),
//           ),
//           Row(
//             children: [
//               Expanded(
//                 child: SummaryKeyValue(
//                   "Transaction Number",
//                   // transferRequest.reference,
//                   "${transaction.transactionRef}",
//                   keyColor: const Color(0xFF6E7191),
//                 ),
//               ),
//               const Icon(
//                 Icons.copy,
//                 size: 15,
//                 color: Color(0xFF054B99),
//               ),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.only(top: 8),
//             child: DecoratedBox(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(10),
//                 border: Border.all(color: const Color(0xFFD9DBE9)),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.stretch,
//                   children: [
//                     const Padding(
//                       padding: EdgeInsets.only(bottom: 8),
//                       child: Text(
//                         "More Actions",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(fontWeight: FontWeight.bold),
//                       ),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         OutlinedButton(
//                           onPressed: () => navigator.pushNamedAndRemoveUntil(
//                             DashboardScreen.routeName,
//                             (_) => false,
//                           ),
//                           style: OutlinedButton.styleFrom(
//                             shape: const StadiumBorder(),
//                             textStyle: context.textTheme.bodySmall?.copyWith(
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           child: const Text("Complete"),
//                         ),
//                         ElevatedButton.icon(
//                           // TODO(Mitchel): implement share receipt
//                           onPressed: () {},
//                           style: ElevatedButton.styleFrom(
//                             foregroundColor: Colors.white,
//                             shape: const StadiumBorder(),
//                             textStyle: context.textTheme.bodySmall?.copyWith(
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           label: const Text("Share Receipt"),
//                           icon: Transform.flip(
//                             flipX: true,
//                             child: const Icon(
//                               Icons.reply_rounded,
//                               color: Colors.white,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           const SizedBox(height: 50),
//         ],
//       ),
//     );
//   }
// }

import "../provider/transaction_reciept_provider.dart";
import "../state/transaction_receipt_state.dart";

class TransactionReceiptScreen extends ConsumerWidget {
  static const routeName = "/transaction_receipt";

  final TransferTransaction? transaction;
  final TransferRequest? transferReq;

  const TransactionReceiptScreen._({
    this.transaction,
    this.transferReq,
    super.key,
  });

  /// Use this constructor when navigating from history
  factory TransactionReceiptScreen.fromTransaction(
      TransferTransaction transaction) {
    return TransactionReceiptScreen._(transaction: transaction);
  }

  /// Use this constructor when navigating after making a transfer
  factory TransactionReceiptScreen.fromRequest(TransferRequest req) {
    return TransactionReceiptScreen._(transferReq: req);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Future.microtask(() {
      ref.read(transactionReceiptProvider.notifier).initializeData(
            transaction: transaction,
            transferRequest: transferReq,
          );
    });

    final notifier = ref.watch(transactionReceiptProvider);
    final state = notifier.state;
    final provider = ref.read(transactionReceiptProvider.notifier);

    return AppScaffold(
      canPop: false,
      onPopInvokedWithResult: (_, __) => provider.navigateToDashboard(),
      appBar: _buildAppBar(context, ref),
      body: _buildBody(context, ref, state),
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
      BuildContext context, WidgetRef ref, TransactionReceiptState state) {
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
      BuildContext context, TransactionReceiptState state) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFD9DBE9)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              "${state.isCredit ? '+' : '-'} ₦${state.amount.formatMoney}",
              style: context.textTheme.headlineMedium?.copyWith(
                color: const Color(0xFF054B99),
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              state.statusText,
              style: context.textTheme.bodySmall?.copyWith(
                color: _getStatusColor(state.statusText),
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 16),
            SummaryKeyValue(
              "Amount",
              "₦${state.amount.formatMoney}",
              fontSize: context.textTheme.bodySmall?.fontSize,
            ),
            SummaryKeyValue(
              "Fee",
              "₦0.00",
              fontSize: context.textTheme.bodySmall?.fontSize,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionDetails(
      BuildContext context, WidgetRef ref, TransactionReceiptState state) {
    const keyColor = Color(0xFF6E7191);

    return Column(
      children: [
        SummaryKeyValue(
          "Transaction Type",
          state.transactionType,
          keyColor: keyColor,
        ),
        const SizedBox(height: 8),
        SummaryKeyValue(
          "Beneficiary Name",
          state.beneficiaryName,
          keyColor: keyColor,
        ),
        const SizedBox(height: 8),
        SummaryKeyValue(
          "Beneficiary Bank",
          state.beneficiaryBank,
          keyColor: keyColor,
        ),
        const SizedBox(height: 8),
        SummaryKeyValue(
          "Beneficiary Account",
          state.beneficiaryAccount,
          keyColor: keyColor,
        ),
        const SizedBox(height: 8),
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
      BuildContext context, WidgetRef ref, String reference) {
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
                    onPressed: () => ref
                        .read(transactionReceiptProvider.notifier)
                        .navigateToDashboard(),
                    style: OutlinedButton.styleFrom(
                      shape: const StadiumBorder(),
                      textStyle: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: const Text("Complete"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => ref
                        .read(transactionReceiptProvider.notifier)
                        .shareReceipt(),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.white,
                      backgroundColor: const Color(0xFF054B99),
                      shape: const StadiumBorder(),
                      textStyle: context.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    label: const Text("Share Receipt"),
                    icon: Transform.flip(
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
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'successful':
      case 'completed':
        return Colors.green;
      case 'pending':
        return Colors.orange;
      case 'failed':
      case 'declined':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
