import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "../../../../../reuseable/components/app_bar_text.dart";
import "../../../../../reuseable/components/app_scaffold.dart";
import "../../../../../reuseable/components/async_value/app_future_builder.dart";
import "../../../../../reuseable/components/async_value/app_loading_state.dart";
import "../../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../../../reuseable/components/buttons/app_elevated_button.dart";
import "../../../../../reuseable/components/inactivity_wrapper.dart";
import "../../../../../reuseable/components/phone_prefix_icon.dart";
import "../../../../../reuseable/components/text_fields/app_text_field.dart";
import "../../../../../reuseable/utils/extensions/num_extension.dart";
import "../../../../../reuseable/utils/show_text.dart";
import "../../../../../reuseable/utils/validators/phone_number_formatter.dart";
import "../../../../../reuseable/utils/validators/validator.dart";
import "../../../home/providers/home_provider.dart";
import "../../provider/billing_overview_provider.dart";
import "../../provider/payment_options_provider.dart";
import "../../state/bill_model.dart";
import "../../state/billing_overview_state.dart";
import "../../state/payment_options_model.dart";
import "billing_amount_field.dart";
import "payment_option_card.dart";
import "textformatter.dart";

class BillingOverviewScreen extends ConsumerWidget {
  final BillProvider provider;
  final List<PaymentOption>? options;

  const BillingOverviewScreen({
    required this.provider,
    super.key,
    this.options,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final paymentOptionsAsync = ref.watch(paymentOptionsProvider(provider));
    final state = ref.watch(billingOverviewProvider(provider.id));
    var wallet = ref.watch(homeProvider);
    var walletBalance =
        double.parse(wallet.wallet?.data!.wallet.availableBalance ?? "0");

    final notifier = ref.watch(billingOverviewProvider(provider.id).notifier);

    final availableWalletData = wallet.wallet?.data;

// 2. If wallet data is not yet loaded, show loading or return early
    if (availableWalletData == null) {
      return const Center(child: CircularProgressIndicator());
    }

// 3. Safely parse balance
    final walletBal =
        double.parse(wallet.wallet?.data!.wallet.availableBalance ?? "0") ??
            0.0;

// 4. Schedule wallet update AFTER build (safe zone)
    Future.microtask(() {
      if (state.walletBalance != walletBal) {
        notifier.updateWalletBalance(walletBal);
      }
    });

    final screenWidth = MediaQuery.of(context).size.width;
    return InactivityWrapper(
      child: AppScaffold(
        appBar: AppBar(
          leading: AppBarBackButton(
            onBackPressed: () {
              final shouldRefetch = paymentOptionsAsync.hasError ||
                  (paymentOptionsAsync.value?.isEmpty ?? true);
              Navigator.of(context).pop(shouldRefetch ? "refetch" : null);
            },
          ),
          title: const AppBarText("BILLING OVERVIEW"),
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
                          child: Text("No payment options available"),
                        ),
                        onData: (options) {
                          if (options.isEmpty) return const SizedBox.shrink();
                          if (provider.type == BillType.airtime &&
                              state.selectedOption == null) {
                            final firstOption = options.first;
                            Future.microtask(() {
                              notifier.onPaymentOptionSelected(firstOption);
                              // Also prefill the amount field (optional, if needed)
                              notifier.updateCustomAmount(
                                  firstOption.amount.toString());
                            });
                          }
                          return Container(
                            padding: const EdgeInsets.fromLTRB(30, 20, 32, 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                            ),
                            child: GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              // gridDelegate:
                              //     SliverGridDelegateWithFixedCrossAxisCount(
                              //   crossAxisCount: 3,
                              //   crossAxisSpacing: 12,
                              //   mainAxisSpacing: 12,
                              //   childAspectRatio:
                              //       screenWidth > 360 ? 0.80 : 0.55,
                              // ),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: _getCrossAxisCount(screenWidth),
                                crossAxisSpacing: screenWidth > 400
                                    ? 16
                                    : screenWidth > 360
                                        ? 12
                                        : 8,
                                mainAxisSpacing: screenWidth > 400
                                    ? 16
                                    : screenWidth > 360
                                        ? 12
                                        : 8,
                                childAspectRatio:
                                    _getChildAspectRatio(screenWidth),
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
                                    if (option.amount > walletBalance) {
                                      showErrorText(
                                        "Amount exceeds wallet balance of ₦${walletBalance.toMoneyFormat}",
                                      );
                                      return;
                                    }
                                    if (provider.type != BillType.airtime) {
                                      notifier.updateCustomAmount(
                                        option.amount.toString(),
                                      );
                                    }
                                  },
                                );
                              },
                            ),
                          );
                        },
                        onError: (error, stackTrace) => Center(
                          child: Text("Error loading options: $error"),
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Comment: Added custom AmountField to fetch and display wallet balance.
                      AmountField(
                        provider: provider,
                        notifier: notifier,
                        state: state,
                      ),
                      const SizedBox(height: 24),

                      // Phone Number Input
                      AppTextField(
                        label: notifier.getPhoneNumberLabel(provider.type),
                        hintText: "8012345678",
                        prefixIcon: const PhonePrefixIcon(),
                        keyboardType: TextInputType.number,
                        textInputAction: TextInputAction.next,
                        inputFormatters: [NigerianPhoneFormatter()],
                        validator:
                            Validator.instance.validateNigerianPhoneNumber,
                        onChanged: notifier.onPhoneNumberChanged,
                      ),

                      const SizedBox(height: 24),

                      // Secondary Input Fields (Meter/Smart Card) - only if options exist
                      if (paymentOptionsAsync.value?.isNotEmpty == true &&
                          notifier.needsValidation(provider.type)) ...[
                        AppTextField(
                          label: notifier.getSecondaryFieldLabel(provider.type),
                          hintText:
                              notifier.getSecondaryFieldHint(provider.type),
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          onChanged: (value) => provider.type ==
                                  BillType.electricity
                              ? notifier.onMeterNumberChanged(value ?? "")
                              : notifier.onSmartCardNumberChanged(value ?? ""),
                          validator: Validator.instance.vaildateString,
                        ),
                        const SizedBox(height: 16),

                        // Validation Button or Result Display
                        if (state.isValidated &&
                            (provider.type == BillType.electricity ||
                                provider.type == BillType.cableTV)) ...[
                          const SizedBox(height: 16),
                          const Text(
                            "Validation Result",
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
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Customer Name: ${state.meterHolderName ?? ''}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.green,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Account Status: ${state.meterHolderName != null ? 'ACTIVE' : ''}',
                                  style: const TextStyle(
                                    fontSize: 14,
                                    color: Colors.green,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ] else ...[
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: _canValidate(state, provider.type)
                                  ? () => provider.type == BillType.electricity
                                      ? notifier.onValidateMeter()
                                      : notifier.onValidateSmartCard()
                                  : null,
                              style: ElevatedButton.styleFrom(
                                foregroundColor: Colors.white,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(50),
                                ),
                              ),
                              child: state.isProcessing
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          Colors.white,
                                        ),
                                      ),
                                    )
                                  : Text(
                                      notifier.getValidationButtonText(
                                          provider.type),
                                    ),
                            ),
                          ),
                        ],

                        const SizedBox(height: 16),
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
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 40),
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

  int _getCrossAxisCount(double screenWidth) {
    if (screenWidth > 600) return 4; // Large tablets
    if (screenWidth > 400) return 3; // Regular tablets/large phones
    if (screenWidth > 320) return 3; // Regular phones
    return 2; // Small phones
  }

  double _getChildAspectRatio(double screenWidth) {
    if (screenWidth > 600) return 0.85; // Large tablets - slightly taller
    if (screenWidth > 480) return 0.75; // Tablets - taller cards
    if (screenWidth > 400) return 0.70; // Large phones - even taller
    if (screenWidth > 360) return 0.65; // Regular phones - much taller
    return 0.60; // Small phones - tallest cards
  }
}
