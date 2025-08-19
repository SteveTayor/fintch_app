// ignore_for_file: avoid_dynamic_calls

import "dart:async";
import "dart:convert";
import "dart:math";

import "package:flutter/material.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/transfer/get_beneficiary_account_response.dart";
import "../../../../services/api/models/transfer/transfer_request.dart";
import "../../../../services/firebase/local_notification/local_notifications_tray.dart";
import "../../../../services/storage/secure_storage_helper.dart";
import "../../../authentication/biometrci/provider/biometric_service.dart";
import "../../../dashboard/providers/dashboard_provider.dart";
import "../../home/providers/home_provider.dart";
import "../../transaction_receipt/views/transaction_receipt_screen.dart";
import "../../transfer_funds/providers/transfer_funds_provider.dart";
import "../../transfer_funds/views/transferfunds_flow/provider/funds_trransfer_flow.dart";
import "../views/bottom_sheets/pin_bottom_sheet.dart";

final transferSummaryProvider = Provider(
  (ref) => TransferSummaryProvider(ref, ref.read(apiServiceProvider)),
);

class TransferSummaryProvider {
  final Ref _ref;
  final ApiService _service;
  TransferSummaryProvider(this._ref, this._service);

  final pinCtrl = TextEditingController();

  void onChanged(String? pin) {
    if (pin == null) return showErrorText("Pin cannot be empty");

    if (pin.length != 4) return;
    makeTransfer();
  }

  Future<void> onProceed() async {
    pinCtrl.clear();
    // Check if biometric is enabled and available
    final biometricService = _ref.read(biometricServiceProvider);
    if (biometricService.isBiometricTransactionEnabled) {
      final isAvailable = await biometricService.isAvailable();
      if (isAvailable) {
        showLoading("Authenticating...");
        final authenticated = await biometricService.authenticate(
          type: BiometricAuthType.transaction,
          cancelButtonText: "Use PIN", // Dynamic button text for transactions
          biometricHint: "",
          biometricRequiredTitle: "Authorize Transfer",
          signInTitle: "Authorize Transfer",
        );
        cancelLoading();

        if (authenticated) {
          // Proceed with transfer if biometric authentication is successful
          final storedPin =
              await SecureStorageHelper.instance.getTransactionPin();
          if (storedPin == null) {
            showErrorText(
              "No valid transaction PIN found. Please enter PIN manually.",
            );
            unawaited(
              openBottomSheet(
                sheet: const PinBottomSheet(),
                height: 270,
              ),
            );
            return;
          }

          // Set the stored PIN in pinCtrl
          pinCtrl.text = storedPin;

          // Proceed with transfer

          await makeTransfer();
          return;
        }
        // If biometric fails or is cancelled, fall back to PIN
        // showText("Biometric authentication failed. Please use PIN.");
      }
    }
    openBottomSheet(sheet: const PinBottomSheet(), height: 270);
  }

  String generatePaymentReference() {
    const prefix = "Tradelenda-";

    // Timestamp in milliseconds since epoch
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    // Generate a random 5-digit sequence
    final randomGen = Random();
    final randomNumber = randomGen.nextInt(99999).toString().padLeft(5, "0");

    // Combine into a single reference
    // Example result: "Tradelenda-167496483920900123"
    return "$prefix$timestamp$randomNumber";
  }

  Future<void> makeTransfer() async {
    try {
      navigator.pop();
      showLoading("verifying");
      var fundsProvider = _ref.read(transferFundsProvider);
      var benficiaryDetails = fundsProvider.beneficiaryAccount!;
      // get sender account details
      var userDetails = _ref.read(homeProvider);
      var senderAcctNo = userDetails.wallet?.data!.wallet.walletIdAccountNumber;

      var senderAcctRes = await _service.getSenderAccount(senderAcctNo!);
      var senderDetails = senderAcctRes.data;
      if (senderDetails == null) {
        throw TradeLendaException(
          "Unable to get your details. Try loggin in again",
        );
      }

      showLoading("making transfer");
      var transferRequest = TransferRequest(
        fromAccount: senderAcctNo,
        uniqueSenderAccountId: senderDetails.accountId,
        fromClientId: senderDetails.clientId,
        fromClient: senderDetails.client,
        fromSavingsId: senderDetails.accountId,
        fromBvn: "",
        toClientId:
            fundsProvider.transferIsIntra ? benficiaryDetails.clientId : "NaN",
        toClient: benficiaryDetails.name,
        toSavingsId: benficiaryDetails.account.id,
        toSession: benficiaryDetails.account.id,
        toBvn: benficiaryDetails.bvn,
        toAccount: benficiaryDetails.account.number,
        toBank:
            fundsProvider.transferIsIntra ? "999999" : fundsProvider.bankCode!,
        amount: fundsProvider.amountCtrl.text.replaceAll(",", ""),
        remark: fundsProvider.narrationCtrl.text.trim(),
        transferType: fundsProvider.transferIsIntra ? "intra" : "inter",
        reference: generatePaymentReference(),
        metaData: TransferMetadata(
          userId: userDetails.wallet?.data!.accountDetails.userId ?? "",
          transactionPin: pinCtrl.text,
        ),
        saveBeneficiary: fundsProvider.saveBeneficiary,
      );
      var res = await _service.transfer(
        transferRequest,
      );
      // this check is because the backend is sending
      // error as a bool or a string... not so good
      if ((res.error.runtimeType == bool && res.error == true) ||
          (res.error.runtimeType == String)) {
        throw TradeLendaException(res.message);
      }
      await _ref.read(transferFlowProvider.notifier).loadSavedBeneficiaries();
      // Cache the successful transaction as a recent one
      final transactionTime = DateTime.now();
      _cacheBeneficiary(
        benficiaryDetails,
        isWalletTransfer: fundsProvider.transferIsIntra,
        transactionTime: transactionTime,
      );
      _ref.read(dashboardProvider).init();
      _ref.read(globalProvider.notifier).repeatedlyCallBalance();
      final amount =
          double.tryParse(fundsProvider.amountCtrl.text.replaceAll(",", "")) ??
              0;

      await flutterLocalNotificationsPlugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique id
        "Transfer Successful",
        "You successfully transferred ₦${amount.toStringAsFixed(2)} to ${benficiaryDetails.name}",
        NotificationDetails(
          android: AndroidNotificationDetails(
            channel.id,
            channel.name,
            channelDescription: channel.description,
            importance: Importance.max,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: DarwinNotificationDetails(),
        ),
        payload: jsonEncode({
          "type": "transfer",
          "beneficiary": benficiaryDetails.name,
          "amount": amount,
        }),
      );

      unawaited(
        // ignore: use_build_context_synchronously
        navigator.context
            .push(TransactionDetailsScreen.fromRequest(transferRequest)),
      );
    } catch (e) {
      showError(e);
    }
  }

  /// Caches recent beneficiary
  void _cacheBeneficiary(
    BeneficiaryAccount beneficiary, {
    required bool isWalletTransfer,
    required DateTime transactionTime,
  }) {
    final flowProvider = _ref.read(transferFlowProvider.notifier);
    final now = DateTime.now();
    final twentyFourHoursAgo = now.subtract(const Duration(hours: 24));
    final accountKey = beneficiary.account.number;

    flowProvider.recentBeneficiaries.removeWhere((acc) =>
        flowProvider.transactionTimestamps[acc.account.number] != null &&
        flowProvider.transactionTimestamps[acc.account.number]!
            .isBefore(twentyFourHoursAgo));
    flowProvider.recentBeneficiaries
        .removeWhere((acc) => acc.account.number == accountKey);
    flowProvider.recentBeneficiaries.insert(0, beneficiary);
    if (flowProvider.recentBeneficiaries.length > 5) {
      flowProvider.recentBeneficiaries.removeLast();
    }

    flowProvider.transactionTimestamps[accountKey] = transactionTime;
    flowProvider.saveBeneficiariesToPrefs();
  }
}

// TODO(Mitchel): Add checks for the success of GetBanks in multiple places
// consider caching it.
