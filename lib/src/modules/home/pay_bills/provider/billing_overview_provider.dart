import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import '../state/bill_model.dart';
import "../state/billing_overview_state.dart";
import "../views/components/billing_summary_screen.dart";

final billingOverviewProvider = StateNotifierProvider.autoDispose
    .family<BillingOverviewNotifier, BillingOverviewState, String>(
  (ref, providerId) => BillingOverviewNotifier(
    ref.watch(apiServiceProvider),
    providerId,
  ),
);

class BillingOverviewNotifier extends StateNotifier<BillingOverviewState> {
  final ApiService _apiService;
  final String _providerId;

  BillingOverviewNotifier(this._apiService, this._providerId)
      : super(const BillingOverviewState());

  // State update methods (from original controller)
  void onPhoneNumberChanged(String? value) {
    if (value != null) {
      state = state.copyWith(phoneNumber: value);
    }
  }

  void onCustomAmountChanged(String value) {
    state = state.copyWith(customAmount: value);
  }

  void onMeterNumberChanged(String value) {
    state = state.copyWith(
      meterNumber: value,
      isValidated: false,
      meterHolderName: null,
    );
  }

  void onSmartCardNumberChanged(String value) {
    state = state.copyWith(
      smartCardNumber: value,
      isValidated: false,
    );
  }

  void onPaymentOptionSelected(PaymentOption option) {
    state = state.copyWith(
      selectedOption: option,
      isValidated: false,
      meterHolderName: null,
    );
  }

  // Direct state update methods (keep these for flexibility)
  void updatePhoneNumber(String phoneNumber) {
    state = state.copyWith(phoneNumber: phoneNumber);
  }

  void updateCustomAmount(String amount) {
    state = state.copyWith(customAmount: amount);
  }

  void updateMeterNumber(String meterNumber) {
    state = state.copyWith(
      meterNumber: meterNumber,
      isValidated: false,
      meterHolderName: null,
    );
  }

  void updateSmartCardNumber(String smartCardNumber) {
    state = state.copyWith(
      smartCardNumber: smartCardNumber,
      isValidated: false,
    );
  }

  void selectPaymentOption(PaymentOption option) {
    state = state.copyWith(
      selectedOption: option,
      isValidated: false,
      meterHolderName: null,
    );
  }

  // Validation methods (from original controller)
  Future<void> onValidateMeter() async {
    await validateMeter();
  }

  Future<void> onValidateSmartCard() async {
    await validateSmartCard();
  }

  Future<void> validateMeter() async {
    if (state.meterNumber.isEmpty) {
      showErrorText('Please enter meter number');
      return;
    }

    state = state.copyWith(isProcessing: true, errorMessage: null);

    try {
      // Replace with your actual API call method and request model
      //final result = await _apiService.validateMeter(
      // ValidateMeterRequest(
      //   providerId: _providerId,
      //   meterNumber: state.meterNumber,
      // ),
      // );

      // if (result.isSuccess) {
      //   state = state.copyWith(
      //     isProcessing: false,
      //     isValidated: true,
      //     meterHolderName: result.data?.holderName,
      //   );
      showText('Meter validated successfully');
      // } else {
      //   state = state.copyWith(
      //     isProcessing: false,
      //     isValidated: false,
      //     errorMessage: result.message,
      //   );
      //   showErrorText(result.message ?? 'Validation failed');
      // }
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        isValidated: false,
        errorMessage: e.toString(),
      );
      showErrorText('An error occurred during validation');
    }
  }

  Future<void> validateSmartCard() async {
    if (state.smartCardNumber.isEmpty) {
      showErrorText('Please enter smart card number');
      return;
    }

    state = state.copyWith(isProcessing: true, errorMessage: null);

    try {
      // Replace with your actual API call method and request model
      // final result = await _apiService.validateSmartCard(
      //   ValidateSmartCardRequest(
      //     providerId: _providerId,
      //     smartCardNumber: state.smartCardNumber,
      //   ),
      // );

      // if (result.isSuccess) {
      //   state = state.copyWith(
      //     isProcessing: false,
      //     isValidated: true,
      //   );
      //   showText('Smart card validated successfully');
      // } else {
      //   state = state.copyWith(
      //     isProcessing: false,
      //     isValidated: false,
      //     errorMessage: result.message,
      //   );
      //   showErrorText(result.message ?? 'Validation failed');
      // }
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        isValidated: false,
        errorMessage: e.toString(),
      );
      showErrorText('An error occurred during validation');
    }
  }

  // Navigation and UI helper methods
  void onNextPressed(BuildContext context, BillProvider provider) {
    if (!state.canProceed) {
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BillingSummaryScreen(
          provider: provider,
          selectedOption: state.selectedOption,
          phoneNumber: state.phoneNumber,
          customAmount: double.tryParse(state.customAmount) ?? 0,
          meterNumber: state.meterNumber,
          smartCardNumber: state.smartCardNumber,
        ),
      ),
    );
  }

  String getTitleText(BillType billType) {
    switch (billType) {
      case BillType.cableTV:
        return 'Select bouquet option';
      case BillType.electricity:
        return 'Select amount option';
      default:
        return 'Select amount option';
    }
  }

  String getPhoneNumberLabel(BillType billType) {
    switch (billType) {
      case BillType.electricity:
        return 'Mobile number *';
      case BillType.cableTV:
        return 'Mobile number *';
      default:
        return 'Mobile number *';
    }
  }

  bool shouldShowCustomAmount(BillType billType) {
    return billType == BillType.airtime || billType == BillType.data;
  }

  String getValidationButtonText(BillType billType) {
    switch (billType) {
      case BillType.electricity:
        return 'Validate Meter';
      case BillType.cableTV:
        return 'Validate Smart Card';
      default:
        return 'Validate';
    }
  }

  String getSecondaryFieldLabel(BillType billType) {
    switch (billType) {
      case BillType.electricity:
        return 'Meter Number *';
      case BillType.cableTV:
        return 'Smart Card Number *';
      default:
        return '';
    }
  }

  String getSecondaryFieldHint(BillType billType) {
    switch (billType) {
      case BillType.electricity:
        return 'Enter meter number';
      case BillType.cableTV:
        return 'Enter smart card number';
      default:
        return '';
    }
  }

  bool needsValidation(BillType billType) {
    return billType == BillType.electricity || billType == BillType.cableTV;
  }

  void clearState() {
    state = const BillingOverviewState();
  }
}
