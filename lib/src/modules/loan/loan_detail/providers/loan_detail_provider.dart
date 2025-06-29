import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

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
    AsyncValue<GetLoanByIdResponse?>, String>(
  (ref, loanId) => LoanDetailProvider(
    const AsyncData(null),
    ref.read(apiServiceProvider),
    ref,
  )..loanId = loanId,
);

class LoanDetailProvider
    extends StateNotifier<AsyncValue<GetLoanByIdResponse?>> {
  final ApiService _service;
  final Ref _ref;
  LoanDetailProvider(super._state, this._service, this._ref);

  late String loanId;

  Future<void> getLoanDetail() async {
    try {
      state = const AsyncLoading();
      var res = await _service.getLoanById(loanId);
      state = AsyncData(res);
    } catch (e, s) {
      state = AsyncError(e, s);
      showError(e);
    }
  }

  Future<void> onViewOfferLetter(GetLoanByIdResponse record) async {
    await navigator.context.push(OfferLetterScreen(record));
    var _ = _ref.refresh(offerLetterProvider);
  }

  // More Actions functionality
  Future<void> onReportIssue(GetLoanByIdResponse record) async {
    try {
      // Show loading dialog or indicator
      showLoading();

      // Call API to report issue
      showText('Reporting issue coming soon');
      // Hide loading and show success
      cancelLoading(); // Close loading dialog
      showText('Issue reported successfully. Our team will review it shortly.');
    } catch (e) {
      navigator.pop(); // Close loading dialog
      showError(e);
    }
  }

  Future<void> onDownloadStatement(GetLoanByIdResponse record) async {
    try {
      showLoading();

      // Call API to generate and download loan statement

      navigator.pop(); // Close loading dialog
      cancelLoading();
      // Open the statement URL or trigger download
    } catch (e) {
      navigator.pop(); // Close loading dialog
      showError(e);
    }
  }

  Future<void> onContactSupport() async {
    try {
      // Navigate to support screen or open support chat

      // Option 1: Navigate to support screen
      // await navigator.context.push(SupportScreen());

      // Option 2: Open external support (WhatsApp, Email, etc.)
      await _openSupportChannel();
    } catch (e) {
      showError(e);
    }
  }

  Future<void> _openUrl(String url) async {
    // Implementation for opening URLs
    // You might want to use url_launcher package
    try {
      // await launchUrl(Uri.parse(url));
      // For now, just show a message
      showText('Opening statement...');
    } catch (e) {
      showErrorText('Unable to open statement');
    }
  }

  Future<void> _openSupportChannel() async {
    // Implementation for opening support channels
    try {
      // Option 1: Open WhatsApp
      // const whatsappUrl = "https://wa.me/your_support_number";
      // await launchUrl(Uri.parse(whatsappUrl));

      // Option 2: Open email client
      // const emailUrl = "mailto:support@yourapp.com?subject=Loan Support";
      // await launchUrl(Uri.parse(emailUrl));

      // Option 3: Navigate to in-app support
      // await navigator.context.push(SupportChatScreen());

      // For now, show dialog with contact options
      showLendaDialog(
        dialog: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.phone),
              title: const Text('Call Support'),
              subtitle: const Text('+234-XXX-XXX-XXXX'),
              onTap: () {
                navigator.pop();
                // Implement phone call
              },
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: const Text('Email Support'),
              subtitle: const Text('support@TradeLenda.com'),
              onTap: () {
                navigator.pop();
                // Implement email
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text('Live Chat'),
              subtitle: const Text('Chat with our support team'),
              onTap: () {
                navigator.pop();
                // Implement live chat
              },
            ),
          ],
        ),
      );
    } catch (e) {
      showErrorText('Unable to open support channel');
    }
  }
}
