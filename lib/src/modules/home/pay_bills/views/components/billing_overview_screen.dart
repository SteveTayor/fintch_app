import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import "../../../../../reuseable/components/app_bar_text.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/async_value/app_loading_state.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../provider/paybills_provider.dart";
import "../../provider/payment_options_provider.dart";
import "../../state/bill_model.dart";

import 'billing_summary_screen.dart';
import "payment_option_card.dart";

class BillingOverviewScreen extends ConsumerStatefulWidget {
  final BillProvider provider;

  const BillingOverviewScreen({
    super.key,
    required this.provider,
  });

  @override
  ConsumerState<BillingOverviewScreen> createState() =>
      _BillingOverviewScreenState();
}

class _BillingOverviewScreenState extends ConsumerState<BillingOverviewScreen> {
  final _phoneController = TextEditingController();
  final _amountController = TextEditingController();
  final _meterController = TextEditingController();
  final _smartCardController = TextEditingController();
  PaymentOption? selectedOption;
  bool isValidated = false;
  String? meterHolderName;

  @override
  void dispose() {
    _phoneController.dispose();
    _amountController.dispose();
    _meterController.dispose();
    _smartCardController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final paymentOptionsAsync =
        ref.watch(paymentOptionsProvider(widget.provider.id));
    final billPaymentState = ref.watch(billPaymentProvider);

    return AppScaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText('BILLING OVERVIEW'),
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
                  Text(
                    _getTitleText(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),

                  AppFutureBuilder<List<PaymentOption>>(
                    state: paymentOptionsAsync,
                    loading: const AppLoadingState(),
                    empty: const Center(
                      child: Text('No payment options available'),
                    ),
                    onData: (options) {
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.1,
                        ),
                        itemCount: options.length,
                        itemBuilder: (context, index) {
                          final option = options[index];
                          return PaymentOptionCard(
                            option: option,
                            isSelected: selectedOption?.id == option.id,
                            onTap: () {
                              setState(() {
                                selectedOption = option;
                              });
                              ref
                                  .read(billPaymentProvider.notifier)
                                  .selectPaymentOption(option);
                            },
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  // Custom amount input for airtime/data
                  if (_shouldShowCustomAmount()) ...[
                    const Text(
                      'Enter amount manually',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: 'Enter amount',
                        prefixText: '₦',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      onChanged: (value) {
                        final amount = double.tryParse(value) ?? 0;
                        ref
                            .read(billPaymentProvider.notifier)
                            .updateCustomAmount(amount);
                      },
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Phone number input
                  Text(
                    _getPhoneNumberLabel(),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              'assets/icons/nigeria_flag.png',
                              width: 20,
                              height: 15,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              '+234',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _phoneController,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            hintText: 'Phone Number',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            filled: true,
                            fillColor: Colors.white,
                          ),
                          onChanged: (value) {
                            ref
                                .read(billPaymentProvider.notifier)
                                .updatePhoneNumber(value);
                          },
                        ),
                      ),
                    ],
                  ),

                  // Meter number input for electricity
                  if (widget.provider.type == BillType.electricity) ...[
                    const SizedBox(height: 24),
                    const Text(
                      'Meter Number *',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _meterController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: 'Enter amount',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      onChanged: (value) {
                        ref
                            .read(billPaymentProvider.notifier)
                            .updateMeterNumber(value);
                        setState(() {
                          isValidated = false;
                          meterHolderName = null;
                        });
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _meterController.text.isNotEmpty &&
                                !billPaymentState.isProcessing
                            ? () async {
                                final isValid = await ref
                                    .read(billPaymentProvider.notifier)
                                    .validateMeter();
                                if (isValid) {
                                  setState(() {
                                    isValidated = true;
                                    meterHolderName =
                                        'Auto generated meter holder name';
                                  });
                                }
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: billPaymentState.isProcessing
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              )
                            : const Text('Validate Meter'),
                      ),
                    ),
                    if (isValidated && meterHolderName != null) ...[
                      const SizedBox(height: 16),
                      const Text(
                        'Meter Holder Name *',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          meterHolderName!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    ],
                  ],

                  // Smart card input for Cable TV
                  if (widget.provider.type == BillType.cableTV) ...[
                    const SizedBox(height: 24),
                    const Text(
                      'SC Number',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _smartCardController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        hintText: 'Enter SC Number',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: true,
                        fillColor: Colors.white,
                      ),
                      onChanged: (value) {
                        ref
                            .read(billPaymentProvider.notifier)
                            .updateSmartCardNumber(value);
                      },
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _smartCardController.text.isNotEmpty &&
                                !billPaymentState.isProcessing
                            ? () async {
                                final isValid = await ref
                                    .read(billPaymentProvider.notifier)
                                    .validateSmartCard();
                                if (isValid) {
                                  setState(() {
                                    isValidated = true;
                                  });
                                }
                              }
                            : null,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: billPaymentState.isProcessing
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                      Colors.white),
                                ),
                              )
                            : const Text('Validate'),
                      ),
                    ),
                  ],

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
                onPressed: _canProceed()
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BillingSummaryScreen(
                              provider: widget.provider,
                              selectedOption: selectedOption,
                              phoneNumber: _phoneController.text,
                              customAmount:
                                  double.tryParse(_amountController.text) ?? 0,
                              meterNumber: _meterController.text,
                              smartCardNumber: _smartCardController.text,
                            ),
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Next',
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

  String _getTitleText() {
    switch (widget.provider.type) {
      case BillType.cableTV:
        return 'Select bouquet option';
      case BillType.electricity:
        return 'Select amount option';
      default:
        return 'Select amount option';
    }
  }

  String _getPhoneNumberLabel() {
    switch (widget.provider.type) {
      case BillType.electricity:
        return 'Mobile number *';
      case BillType.cableTV:
        return 'Mobile number *';
      default:
        return 'Mobile number *';
    }
  }

  bool _shouldShowCustomAmount() {
    return widget.provider.type == BillType.airtime ||
        widget.provider.type == BillType.data;
  }

  bool _canProceed() {
    final hasSelectedOption = selectedOption != null ||
        ((_shouldShowCustomAmount() && _amountController.text.isNotEmpty));
    final hasPhoneNumber = _phoneController.text.isNotEmpty;

    if (widget.provider.type == BillType.electricity) {
      return hasSelectedOption && hasPhoneNumber && isValidated;
    } else if (widget.provider.type == BillType.cableTV) {
      return hasSelectedOption && hasPhoneNumber && isValidated;
    }

    return hasSelectedOption && hasPhoneNumber;
  }
}
