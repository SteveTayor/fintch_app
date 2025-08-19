import "dart:async";
import "dart:convert";

import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_local_notifications/flutter_local_notifications.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../configs/route_config.dart";
import "../../../../reuseable/components/loading/show_loading.dart";
import "../../../../reuseable/providers/global_provider.dart";
import "../../../../reuseable/utils/show_error.dart";
import "../../../../reuseable/utils/show_text.dart";
import "../../../../services/api/api_service.dart";
import "../../../../services/api/models/loan/apply_for_loan_request.dart";
import "../../../../services/firebase/local_notification/local_notifications_tray.dart";
import "../../../dashboard/views/dashboard_screen.dart";
import "../../../terms_and_condition/views/terms_and_conditions_screen.dart";
import "../models/request_new_loan_state.dart";

final requestNewLoanProvider =
    StateNotifierProvider<RequestNewLoanProvider, RequestNewLoanState>(
  (ref) => RequestNewLoanProvider(
    ref.read(apiServiceProvider),
    ref,
    RequestNewLoanState(),
  ),
);

class RequestNewLoanProvider extends StateNotifier<RequestNewLoanState> {
  final ApiService _service;
  final Ref _ref;
  RequestNewLoanProvider(this._service, this._ref, super._state) {
    pageController.addListener(() {
      currentPage = pageController.page?.toInt() ?? 0;
      state = state.copyWith(canPop: currentPage == 0);
    });

    // Fetch durations immediately
    fetchLoanDurations();
  }

  final formKey = GlobalKey<FormState>();

  final pageController = PageController();
  int currentPage = 0;

  final emailCtrl = TextEditingController();
  final amountCtrl = TextEditingController();
  final noteCtrl = TextEditingController();

  void onLoanTypeChanged(String? value) {
    if (value == null) return;
    state = state.copyWith(loanType: value);
  }

  void onLoanDurationChanged(String? value) {
    if (value == null) return;
    state = state.copyWith(loanDuration: value);
  }

  void onReasonChanged(String? value) {
    if (value == null) return;
    state = state.copyWith(reason: value);
  }

  Future<void> onBackPressed(BuildContext context) async {
    if (currentPage == 1) {
      return pageController.previousPage(
        duration: Durations.medium4,
        curve: Curves.fastLinearToSlowEaseIn,
      );
    }
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop();
    } else {
      unawaited(
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(DashboardScreen.routeName, (route) => false),
      );
    }
  }

  Future<void> onContinue() async {
    bool isValid = formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    unawaited(getSummary());
    await pageController.nextPage(
      duration: Durations.medium4,
      curve: Curves.fastLinearToSlowEaseIn,
    );
  }

  Future<void> getSummary() async {
    try {
      state = state.copyWith(summary: const AsyncLoading());
      var res = await _service.getLoanSummary(
        amount: amountCtrl.text.replaceAll(",", ""),
        tenor: state.loanDuration!,
        type: state.loanType!,
      );
      state = state.copyWith(summary: AsyncData(res));
    } catch (e, s) {
      state = state.copyWith(summary: AsyncError(e, s));
    }
  }

  Future<void> onApply() async {
    try {
      showLoading("Applying for loan");
      await _service.applyForLoan(
        ApplyForLoanRequest(
          amount: double.parse(amountCtrl.text.replaceAll(",", "")),
          email: emailCtrl.text,
          loanTenor: state.loanDuration!,
          loanType: state.loanType!,
          reason: state.reason!,
          note: noteCtrl.text,
        ),
      );
      await _ref.read(globalProvider.notifier).getLoans();
      showText("Your application will be reviewed shortly");
      final payload = jsonEncode({
        "type": "loans",
        "amount": amountCtrl.text.replaceAll(",", ""),
        "tenor": state.loanDuration,
        "loanType": state.loanType,
      });

      await flutterLocalNotificationsPlugin.show(
        DateTime.now().millisecondsSinceEpoch ~/ 1000, // unique id
        "Loan Application Submitted",
        "Your ₦${amountCtrl.text} loan application has been submitted successfully.",
        NotificationDetails(
          android: AndroidNotificationDetails(
            channel.id,
            channel.name,
            channelDescription: channel.description,
            importance: Importance.max,
            priority: Priority.high,
            icon: '@mipmap/ic_launcher',
          ),
          iOS: const DarwinNotificationDetails(),
        ),
        payload: payload,
      );
      navigator.pop();
    } catch (e) {
      showError(e);
    }
  }

  Future<void> fetchLoanDurations() async {
    try {
      final response = await Dio().get(
        "https://prime.tradelenda.com/api/v1/loans/duration",
      );
      final data = response.data as Map<String, dynamic>;

      final durations = data.values.map((e) => e.toString()).toList();

      state = state.copyWith(durationOptions: durations);
    } catch (e) {
      showError("Failed to fetch loan durations");
    }
  }

  void onTermsAndConditions(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const TermsAndConditionsScreen()),
    );
  }
}
