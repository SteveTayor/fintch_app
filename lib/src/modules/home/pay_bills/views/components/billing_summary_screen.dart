import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../../reuseable/components/app_bar_text.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../services/inactivity/inactivity_service.dart";
import "../../provider/bill_summary_provider.dart";
import "../../state/bill_model.dart";
import "../../state/payment_options_model.dart";

class BillingSummaryScreen extends ConsumerStatefulWidget {
  final BillProvider provider;
  final PaymentOption? selectedOption;
  final String phoneNumber;
  final double customAmount;
  final String meterNumber;
  final String smartCardNumber;

  const BillingSummaryScreen({
    required this.provider,
    required this.phoneNumber,
    super.key,
    this.selectedOption,
    this.customAmount = 0,
    this.meterNumber = "",
    this.smartCardNumber = "",
  });

  @override
  ConsumerState<BillingSummaryScreen> createState() =>
      _BillingSummaryScreenState();
}

class _BillingSummaryScreenState extends ConsumerState<BillingSummaryScreen> {
  @override
  void dispose() {
    // Clean up inactivity service when app is disposed
    InactivityService.instance.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final amount = widget.customAmount > 0
        ? widget.customAmount
        : (widget.selectedOption?.amount ?? 0);

    const transactionFee = 0.0; // 1% transaction fee
    final total = amount + transactionFee;
    final notifier =
        ref.watch(billingSummaryProvider(widget.provider.id).notifier);

    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: const AppBarBackButton(),
          title: const AppBarText("BILLING SUMMARY"),
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
        ),
        backgroundColor: Colors.grey.shade50,
        body: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Summary Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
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
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Amount - larger and centered
                          Center(
                            child: Column(
                              children: [
                                Text(
                                  "Amount",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  "₦${amount.toStringAsFixed(2)}",
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 32),

                          // To: Phone number
                          _buildSummaryRow("To:", widget.phoneNumber),
                          const SizedBox(height: 16),

                          _buildSummaryRow("Bill Type", _getBillTypeText()),
                          const SizedBox(height: 16),

                          _buildSummaryRow(
                            "Transaction fee",
                            "₦${transactionFee.toStringAsFixed(2)}",
                          ),
                          const SizedBox(height: 16),

                          _buildSummaryRow("Description", _getDescription()),
                          const SizedBox(height: 16),

                          _buildSummaryRow("Network", widget.provider.name),

                          const SizedBox(height: 32),

                          // Total section with different styling
                          Container(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            decoration: BoxDecoration(
                              border: Border(
                                top: BorderSide(color: Colors.grey.shade200),
                              ),
                            ),
                            child: _buildSummaryRow(
                              "Total",
                              "₦${total.toStringAsFixed(2)}",
                              isTotal: true,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 100), // Space for bottom button
                  ],
                ),
              ),
            ),

            // Bottom button
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: ref
                          .watch(billingSummaryProvider(widget.provider.id))
                          .isProcessing
                      ? null
                      : () => notifier.onProceed(
                            provider: widget.provider,
                            phoneNumber: widget.phoneNumber,
                            amount: amount,
                            meterNumber: widget.meterNumber,
                            smartCardNumber: widget.smartCardNumber,
                            selectedOption: widget.selectedOption,
                          ),
                  style: ElevatedButton.styleFrom(
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                  ),
                  child: ref
                          .watch(billingSummaryProvider(widget.provider.id))
                          .isProcessing
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Text(
                          "Proceed",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: isTotal ? Colors.black : Colors.grey.shade800,
          ),
        ),
      ],
    );
  }

  String _getBillTypeText() {
    switch (widget.provider.type) {
      case BillType.airtime:
        return "Airtime purchase";
      case BillType.data:
        return "Data purchase";
      case BillType.electricity:
        return "Electricity bill";
      case BillType.cableTV:
        return "Cable TV subscription";
    }
  }

  String _getDescription() {
    if (widget.selectedOption != null) {
      return widget.selectedOption!.name;
    }
    return "product purchase";
  }
}
// class BillingSummaryScreen extends ConsumerStatefulWidget {
//   final BillProvider provider;
//   final PaymentOption? selectedOption;
//   final String phoneNumber;
//   final double customAmount;
//   final String meterNumber;
//   final String smartCardNumber;

//   const BillingSummaryScreen({
//     super.key,
//     required this.provider,
//     this.selectedOption,
//     required this.phoneNumber,
//     this.customAmount = 0,
//     this.meterNumber = '',
//     this.smartCardNumber = '',
//   });

//   @override
//   ConsumerState<BillingSummaryScreen> createState() =>
//       _BillingSummaryScreenState();
// }

// class _BillingSummaryScreenState extends ConsumerState<BillingSummaryScreen> {
//   bool isProcessing = false;

//   @override
//   Widget build(BuildContext context) {
//     final amount = widget.selectedOption?.amount ?? widget.customAmount;
//     final transactionFee = amount * 0.01; // 1% transaction fee
//     final total = amount + transactionFee;

//     return AppScaffold(
//       appBar: AppBar(
//         leading: const AppBarBackButton(),
//         title: const AppBarText('BILLING SUMMARY'),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         elevation: 0,
//       ),
//       backgroundColor: Colors.grey.shade50,
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   // Summary Card
//                   Container(
//                     width: double.infinity,
//                     padding: const EdgeInsets.all(24),
//                     decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(12),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.grey.shade200,
//                           blurRadius: 8,
//                           offset: const Offset(0, 2),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Amount - larger and centered
//                         Center(
//                           child: Column(
//                             children: [
//                               Text(
//                                 'Amount',
//                                 style: TextStyle(
//                                   fontSize: 14,
//                                   color: Colors.grey.shade600,
//                                   fontWeight: FontWeight.normal,
//                                 ),
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 '₦${amount.toStringAsFixed(2)}',
//                                 style: const TextStyle(
//                                   fontSize: 24,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         const SizedBox(height: 32),

//                         // To: Phone number
//                         _buildSummaryRow('To:', widget.phoneNumber),
//                         const SizedBox(height: 16),

//                         _buildSummaryRow('Bill Type', _getBillTypeText()),
//                         const SizedBox(height: 16),

//                         _buildSummaryRow('Transaction fee',
//                             '₦${transactionFee.toStringAsFixed(2)}'),
//                         const SizedBox(height: 16),

//                         _buildSummaryRow('Description', _getDescription()),
//                         const SizedBox(height: 16),

//                         _buildSummaryRow('Network', widget.provider.name),

//                         const SizedBox(height: 32),

//                         // Total section with different styling
//                         Container(
//                           padding: const EdgeInsets.symmetric(vertical: 16),
//                           decoration: BoxDecoration(
//                             border: Border(
//                               top: BorderSide(color: Colors.grey.shade200),
//                             ),
//                           ),
//                           child: _buildSummaryRow(
//                             'Total',
//                             '₦${total.toStringAsFixed(2)}',
//                             isTotal: true,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),

//                   const SizedBox(height: 100), // Space for bottom button
//                 ],
//               ),
//             ),
//           ),

//           // Bottom button
//           Container(
//             padding: const EdgeInsets.all(16),
//             color: Colors.white,
//             child: SizedBox(
//               width: double.infinity,
//               child: ElevatedButton(
//                 onPressed: isProcessing ? null : _processPayment,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: const Color(0xFF1976D2),
//                   foregroundColor: Colors.white,
//                   padding: const EdgeInsets.symmetric(vertical: 16),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                 ),
//                 child: isProcessing
//                     ? const SizedBox(
//                         width: 20,
//                         height: 20,
//                         child: CircularProgressIndicator(
//                           strokeWidth: 2,
//                           valueColor:
//                               AlwaysStoppedAnimation<Color>(Colors.white),
//                         ),
//                       )
//                     : const Text(
//                         'Proceed',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text(
//           label,
//           style: TextStyle(
//             fontSize: 14,
//             color: Colors.grey.shade600,
//             fontWeight: FontWeight.normal,
//           ),
//         ),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 14,
//             fontWeight: FontWeight.w600,
//             color: isTotal ? Colors.black : Colors.grey.shade800,
//           ),
//         ),
//       ],
//     );
//   }

//   String _generateReference() {
//     return DateTime.now().millisecondsSinceEpoch.toString().substring(0, 12);
//   }

//   String _getBillTypeText() {
//     switch (widget.provider.type) {
//       case BillType.airtime:
//         return 'Airtime purchase';
//       case BillType.data:
//         return 'Data purchase';
//       case BillType.electricity:
//         return 'Electricity bill';
//       case BillType.cableTV:
//         return 'Cable TV subscription';
//     }
//   }

//   String _getDescription() {
//     if (widget.selectedOption != null) {
//       return widget.selectedOption!.description ?? 'mtn airtime purchase';
//     }
//     return 'mtn airtime purchase';
//   }

//   Future<void> _processPayment() async {
//     setState(() {
//       isProcessing = true;
//     });

//     try {
//       // final transaction =
//       //     await ref.read(billPaymentProvider.notifier).processPayment();

//       // if (transaction != null && mounted) {
//       //   Navigator.pushReplacement(
//       //     context,
//       //     MaterialPageRoute(
//       //       builder: (context) =>
//       //           PaymentSuccessScreen(transaction: transaction),
//       //     ),
//       //   );
//       // }
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(content: Text('Payment failed: ${e.toString()}')),
//         );
//       }
//     } finally {
//       if (mounted) {
//         setState(() {
//           isProcessing = false;
//         });
//       }
//     }
//   }
// }
