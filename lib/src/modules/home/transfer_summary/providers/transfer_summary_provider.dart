// ignore_for_file: avoid_dynamic_calls

import "dart:async";
import "dart:math";

import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/open_bottom_sheet.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/transfer/transfer_request.dart";
import "../../home/providers/home_provider.dart";
import "../../transaction_receipt/views/transaction_receipt_screen.dart";
import "../../transfer_funds/providers/transfer_funds_provider.dart";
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

  void onProceed() {
    pinCtrl.clear();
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
      var senderAcctNo = userDetails.wallet.data!.wallet.walletIdAccountNumber;

      var senderAcctRes = await _service.getSenderAccount(senderAcctNo);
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
            fundsProvider.transferIsIntra ? benficiaryDetails.clientId : "",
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
          userId: userDetails.wallet.data!.accountDetails.userId,
          transactionPin: pinCtrl.text,
        ),
      );
      var res = await _service.transfer(
        transferRequest,
      );
      // this check is because the backend is sending
      // error as a bool or a string... not so good
      if ((res.error.runtimeType == bool && res.error) ||
          (res.error.runtimeType == String)) {
        throw TradeLendaException(res.message);
      }

      unawaited(
        // ignore: use_build_context_synchronously
        navigator.context.push(
          TransactionReceiptScreen(
            transferRequest: transferRequest,
          ),
        ),
      );
    } catch (e) {
      showError(e);
    }
  }
}

// TODO(Mitchel): Add checks for the success of GetBanks in multiple places
// consider caching it.
