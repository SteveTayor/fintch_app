// billing_overview_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import "../../../../../reuseable/components/app_bar_text.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/async_value/app_loading_state.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/phone_prefix_icon.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/components/text_fields/app_text_field_dropdown.dart";
import "../../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../provider/billing_overview_provider.dart";
import "../../provider/payment_options_provider.dart";
import "../../state/bill_model.dart";
import "../../state/billing_overview_state.dart";
import "payment_option_card.dart";

class BillingOverviewScreen extends ConsumerWidget {
  final BillProvider provider;

  const BillingOverviewScreen({
    super.key,
    required this.provider,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paymentOptionsAsync = ref.watch(paymentOptionsProvider(provider.id));
    final state = ref.watch(billingOverviewProvider(provider.id));
    final notifier = ref.watch(billingOverviewProvider(provider.id).notifier);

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
                            isSelected: state.selectedOption?.id == option.id,
                            onTap: () =>
                                notifier.onPaymentOptionSelected(option),
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 24),

                  // Custom Amount Input
                  if (notifier.shouldShowCustomAmount(provider.type)) ...[
                    AppTextField(
                      label: "Enter amount manually",
                      hintText: "Enter amount",
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.next,
                      onChanged: (value) => notifier.updateCustomAmount(value!),
                      validator: (value) => Validator.instance.validateAmount(
                        value,
                        double.maxFinite,
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],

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

                  // Secondary Input Fields (Meter/Smart Card)
                  if (notifier.needsValidation(provider.type)) ...[
                    AppTextField(
                      label: notifier.getSecondaryFieldLabel(provider.type),
                      hintText: notifier.getSecondaryFieldHint(provider.type),
                      keyboardType: TextInputType.number,
                      textInputAction: TextInputAction.done,
                      onChanged: (value) =>
                          provider.type == BillType.electricity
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

          // Bottom Button
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: state.canProceed
                    ? () => notifier.onNextPressed(context, provider)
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
