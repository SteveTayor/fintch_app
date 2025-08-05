import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:url_launcher/url_launcher.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/utils/extensions/context_extension.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_lenda_dialog.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/loan/get_loan_by_id_response.dart";
import "../../offer_letter/providers/offer_letter_provider.dart";
import "../../offer_letter/views/offer_letter_screen.dart";

final loanDetailProvider = StateNotifierProvider.family<LoanDetailProvider,
    AsyncValue<GetLoanByIdResponse?>, String?>(
  (ref, loanId) => LoanDetailProvider(
    const AsyncData(null),
    ref.read(apiServiceProvider),
    ref,
    loanId,
  ),
);

class LoanDetailProvider
    extends StateNotifier<AsyncValue<GetLoanByIdResponse?>> {
  final ApiService _service;
  final Ref _ref;
  String? _loanId;

  LoanDetailProvider(super._state, this._service, this._ref, this._loanId) {
    if (_loanId != null) {
      _fetchLoanDetail();
    }
  }

  String? get loanId => _loanId;

  set loanId(String? newLoanId) {
    if (_loanId != newLoanId) {
      _loanId = newLoanId;
      if (_loanId != null) {
        _fetchLoanDetail();
      } else {
        state = const AsyncData(null); // Reset state if no ID
      }
    }
  }

  Future<void> _fetchLoanDetail() async {
    if (_loanId == null) {
      return;
    }
    try {
      state = const AsyncLoading();
      var res = await _service.getLoanById(_loanId!);
      state = AsyncData(res);
    } catch (e, s) {
      state = AsyncError(e, s);
      showError(e);
    }
  }

  Future<void> getLoanDetail() async => _fetchLoanDetail();

  Future<void> onViewOfferLetter(GetLoanByIdResponse record) async {
    await navigator.context
        .push(OfferLetterScreen(record)); // Adjust OfferLetterScreen if needed
    var _ = _ref.refresh(offerLetterProvider);
  }

  Future<void> onReportIssue(GetLoanByIdResponse record) async {
    try {
      showLoading();
      // showText("Reporting issue coming soon");
      final ref = record.id;
      final subject = Uri.encodeComponent("Loan Transaction Issue: $ref");
      final body = Uri.encodeComponent(
        "Hello,\n\nI have a complaint about a loan transaction with id: $ref.\n\nPlease assist.\n\nThanks.",
      );

      final Uri emailUri = Uri(
        scheme: 'mailto',
        path: 'support@tradelenda.com', // <-- support email
        query: 'subject=$subject&body=$body',
      );

      // if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
      cancelLoading();
      showText("Issue reported successfully. Our team will review it shortly.");
    } catch (e) {
      navigator.pop();
      showError(e);
    }
  }

  Future<void> onDownloadStatement(GetLoanByIdResponse record) async {
    try {
      showLoading();
      navigator.pop();
      cancelLoading();
    } catch (e) {
      navigator.pop();
      showError(e);
    }
  }

  Future<void> onContactSupport() async {
    try {
      await _openSupportChannel();
    } catch (e) {
      showError(e);
    }
  }

  Future<void> _openUrl(String url) async {
    try {
      showText("Opening statement...");
    } catch (e) {
      showErrorText("Unable to open statement");
    }
  }

  Future<void> _openSupportChannel() async {
    try {
      showLendaDialog(
        dialog: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text("Call Support"),
              subtitle: const Text("+234-XXX-XXX-XXXX"),
              onTap: () => navigator.pop(),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text("Email Support"),
              subtitle: const Text("support@TradeLenda.com"),
              onTap: () => navigator.pop(),
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text("Live Chat"),
              subtitle: const Text("Chat with our support team"),
              onTap: () => navigator.pop(),
            ),
          ],
        ),
      );
    } catch (e) {
      showErrorText("Unable to open support channel");
    }
  }
}
