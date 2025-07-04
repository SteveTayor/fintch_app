import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import "../../../../../reuseable/components/app_bar_text.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/async_value/app_loading_state.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/phone_prefix_icon.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../provider/billing_overview_provider.dart";
import "../../provider/payment_options_provider.dart";
import "../../state/bill_model.dart";
import "../../state/billing_overview_state.dart";
import "../../state/payment_options_model.dart";
import "payment_option_card.dart";

class BillingOverviewScreen extends ConsumerWidget {
  final BillProvider provider;
  final List<PaymentOption>? options;

  const BillingOverviewScreen({
    super.key,
    required this.provider,
    this.options,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paymentOptionsAsync = ref.watch(paymentOptionsProvider(provider));
    final state = ref.watch(billingOverviewProvider(provider.id));
    final notifier = ref.watch(billingOverviewProvider(provider.id).notifier);

    return AppScaffold(
      appBar: AppBar(
        leading: AppBarBackButton(
          onBackPressed: () {
            final shouldRefetch = paymentOptionsAsync.hasError ||
                (paymentOptionsAsync.value?.isEmpty ?? true);
            Navigator.of(context).pop(shouldRefetch ? 'refetch' : null);
          },
        ),
        title: const AppBarText('BILLING OVERVIEW'),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await notifier.retryPaymentOptions(provider);
              },
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      notifier.getTitleText(provider.type),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Payment Options Grid
                    AppFutureBuilder<List<PaymentOption>>(
                      state: paymentOptionsAsync,
                      loading: const AppLoadingState(),
                      empty: const Center(
                        child: Text('No payment options available'),
                      ),
                      onData: (options) {
                        if (options.isEmpty) return const SizedBox.shrink();
                        return Container(
                          padding: const EdgeInsets.fromLTRB(30, 20, 32, 20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.grey.shade300,
                              width: 1,
                            ),
                          ),
                          child: GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.75,
                            ),
                            itemCount: options.length,
                            itemBuilder: (context, index) {
                              final option = options[index];
                              return PaymentOptionCard(
                                provider: provider,
                                option: option,
                                isSelected:
                                    state.selectedOption?.id == option.id,
                                onTap: () {
                                  notifier.onPaymentOptionSelected(option);
                                  if (provider.type != BillType.airtime) {
                                    notifier.updateCustomAmount(
                                        option.amount.toString());
                                  }
                                },
                              );
                            },
                          ),
                        );
                      },
                      onError: (error, stackTrace) => Center(
                        child: Text('Error loading options: $error'),
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Amount Input (always visible, behavior varies by type)
                    // AppTextField(
                    //   label: "Enter amount",
                    //   hintText: "Enter amount",
                    //   keyboardType: TextInputType.number,
                    //   textInputAction: TextInputAction.next,
                    //   onChanged: (value) {
                    //     if (provider.type == BillType.airtime) {
                    //       notifier.updateCustomAmount(value ?? '');
                    //     }
                    //   },
                    //   readOnly: provider.type != BillType.airtime,
                    //   controller: TextEditingController(
                    //       text: state.customAmount.isNotEmpty
                    //           ? state.customAmount
                    //           : (state.selectedOption?.amount.toString() ?? '')),
                    //   validator: (value) => provider.type == BillType.airtime
                    //       ? Validator.instance
                    //           .validateAmount(value, double.maxFinite)
                    //       : null,
                    // ),
                    // Amount Input (always visible, behavior varies by type)
                    AppTextField(
                      label: provider.type == BillType.airtime
                          ? "Enter amount manually"
                          : "(autofilled) Amount",
                      hintText: "Enter amount",
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      onChanged: (value) {
                        if (provider.type == BillType.airtime &&
                            value != null) {
                          notifier.updateCustomAmount(value);
                        }
                      },
                      readOnly: provider.type != BillType.airtime,
                      controller: notifier.amountCtrl,
                      validator: (value) => provider.type == BillType.airtime
                          ? Validator.instance
                              .validateAmount(value, double.maxFinite)
                          : null,
                    ),
                    const SizedBox(height: 24),

                    // Phone Number Input
                    AppTextField(
                      label: notifier.getPhoneNumberLabel(provider.type),
                      hintText: "08012345678",
                      prefixIcon: const PhonePrefixIcon(),
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      inputFormatters: [NumberInputFormatter()],
                      validator: Validator.instance.validateNigerianPhoneNumber,
                      onChanged: notifier.onPhoneNumberChanged,
                    ),

                    const SizedBox(height: 24),

                    // Secondary Input Fields (Meter/Smart Card) - only if options exist
                    if (paymentOptionsAsync.value?.isNotEmpty == true &&
                        notifier.needsValidation(provider.type)) ...[
                      AppTextField(
                        label: notifier.getSecondaryFieldLabel(provider.type),
                        hintText: notifier.getSecondaryFieldHint(provider.type),
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.done,
                        onChanged: (value) => provider.type ==
                                BillType.electricity
                            ? notifier.onMeterNumberChanged(value ?? '')
                            : notifier.onSmartCardNumberChanged(value ?? ''),
                        validator: Validator.instance.vaildateString,
                      ),
                      const SizedBox(height: 16),

                      // Validation Button
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _canValidate(state, provider.type)
                              ? () => provider.type == BillType.electricity
                                  ? notifier.onValidateMeter()
                                  : notifier.onValidateSmartCard()
                              : null,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: state.isProcessing
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                  ),
                                )
                              : Text(notifier
                                  .getValidationButtonText(provider.type)),
                        ),
                      ),

                      // Meter Holder Name Display
                      if (state.isValidated &&
                          state.meterHolderName != null &&
                          provider.type == BillType.electricity) ...[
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
                            state.meterHolderName!,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ],
                    ],

                    const SizedBox(height: 100), // Space for bottom button
                  ],
                ),
              ),
            ),
          ),

          // Bottom Button - only if options exist
          if (paymentOptionsAsync.value?.isNotEmpty == true) ...[
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: SizedBox(
                width: double.infinity,
                child: AppElevatedButton(
                  text: "Next",
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  onPressed: state.canProceed
                      ? () => notifier.onNextPressed(context, provider)
                      : null,
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ],
      ),
    );
  }

  bool _canValidate(BillingOverviewState state, BillType billType) {
    if (state.isProcessing) return false;

    switch (billType) {
      case BillType.electricity:
        return state.meterNumber.isNotEmpty;
      case BillType.cableTV:
        return state.smartCardNumber.isNotEmpty;
      default:
        return false;
    }
  }
}
