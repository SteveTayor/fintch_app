import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import "../../../../../reuseable/components/app_bar_text.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../provider/paybills_provider.dart";
import "../../state/bill_model.dart";
import "billing_payment_screen.dart";

class BillingSummaryScreen extends ConsumerStatefulWidget {
  final BillProvider provider;
  final PaymentOption? selectedOption;
  final String phoneNumber;
  final double customAmount;
  final String meterNumber;
  final String smartCardNumber;

  const BillingSummaryScreen({
    super.key,
    required this.provider,
    this.selectedOption,
    required this.phoneNumber,
    this.customAmount = 0,
    this.meterNumber = '',
    this.smartCardNumber = '',
  });

  @override
  ConsumerState<BillingSummaryScreen> createState() =>
      _BillingSummaryScreenState();
}

class _BillingSummaryScreenState extends ConsumerState<BillingSummaryScreen> {
  bool isProcessing = false;

  @override
  Widget build(BuildContext context) {
    final amount = widget.selectedOption?.amount ?? widget.customAmount;
    final transactionFee = amount * 0.01; // 1% transaction fee
    final total = amount + transactionFee;

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText('BILLING SUMMARY'),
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _buildSummaryRow(
                            'Amount', '₦${amount.toStringAsFixed(2)}'),
                        const SizedBox(height: 12),
                        _buildSummaryRow('Reference', _generateReference()),
                        const SizedBox(height: 12),
                        _buildSummaryRow('Bill Type', _getBillTypeText()),
                        const SizedBox(height: 12),
                        _buildSummaryRow('Transaction fee',
                            '₦${transactionFee.toStringAsFixed(2)}'),
                        const SizedBox(height: 12),
                        _buildSummaryRow('Description', _getDescription()),
                        const SizedBox(height: 12),
                        _buildSummaryRow('Network', widget.provider.name),
                        const Divider(height: 24),
                        _buildSummaryRow(
                          'Total',
                          '₦${total.toStringAsFixed(2)}',
                          isTotal: true,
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
                onPressed: isProcessing ? null : _processPayment,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: isProcessing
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
                        'Proceed',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ),
        ],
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
            fontWeight: isTotal ? FontWeight.w600 : FontWeight.normal,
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

  String _generateReference() {
    return DateTime.now().millisecondsSinceEpoch.toString().substring(0, 12);
  }

  String _getBillTypeText() {
    switch (widget.provider.type) {
      case BillType.airtime:
        return 'AIRTIME PURCHASE';
      case BillType.data:
        return 'DATA PURCHASE';
      case BillType.electricity:
        return 'ELECTRICITY BILL';
      case BillType.cableTV:
        return 'CABLE TV SUBSCRIPTION';
    }
  }

  String _getDescription() {
    if (widget.selectedOption != null) {
      return widget.selectedOption!.description ?? 'mtn airtime purchase';
    }
    return 'mtn airtime purchase';
  }

  Future<void> _processPayment() async {
    setState(() {
      isProcessing = true;
    });

    try {
      final transaction =
          await ref.read(billPaymentProvider.notifier).processPayment();

      if (transaction != null && mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) =>
                PaymentSuccessScreen(transaction: transaction),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Payment failed: ${e.toString()}')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isProcessing = false;
        });
      }
    }
  }
}
