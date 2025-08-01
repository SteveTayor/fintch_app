import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/app_bar_text.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";

class PaymentSuccessScreen extends ConsumerWidget {
  // final Transaction transaction;

  const PaymentSuccessScreen({
    super.key,
    // required this.transaction,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("PAYMENT SUCCESS"),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        backgroundColor: Colors.grey.shade50,
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Success Icon
                    Container(
                      width: 100,
                      height: 100,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: 50,
                      ),
                    ),

                    const SizedBox(height: 32),

                    const Text(
                      "Payment Successful!",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 16),

                    // Text(
                    //   'Your ${transaction.billType} payment has been processed successfully.',
                    //   style: TextStyle(
                    //     fontSize: 16,
                    //     color: Colors.grey.shade600,
                    //   ),
                    //   textAlign: TextAlign.center,
                    // ),

                    const SizedBox(height: 32),

                    // Transaction Details
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // _buildDetailRow('Transaction ID', transaction.id),
                          // const SizedBox(height: 12),
                          // _buildDetailRow('Amount',
                          //     '₦${transaction.amount.toStringAsFixed(2)}'),
                          // const SizedBox(height: 12),
                          // _buildDetailRow(
                          //     'Phone Number', transaction.phoneNumber),
                          // const SizedBox(height: 12),
                          // _buildDetailRow('Network', transaction.network),
                          // const SizedBox(height: 12),
                          // _buildDetailRow(
                          //     'Date', _formatDate(transaction.createdAt)),
                          SizedBox(height: 12),
                          // _buildDetailRow(
                          //     'Status', _getStatusText(transaction.status)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom buttons
              Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // Share receipt functionality
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Share Receipt",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        // Reset the state and navigate back to main screen
                        // ref.read(payBillsNotifierProvider.notifier).reset();
                        // Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.blue,
                        side: const BorderSide(color: Colors.blue),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text(
                        "Back to Home",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year} ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  // String _getStatusText(TransactionStatus status) {
  // return '';
  // switch (status) {
  //   case TransactionStatus.successful:
  //     return 'Successful';
  //   case TransactionStatus.pending:
  //     return 'Pending';
  //   case TransactionStatus.failed:
  //     return 'Failed';
  // }
  // }
}
