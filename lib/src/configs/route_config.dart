import "dart:developer";

import "package:flutter/cupertino.dart";

import "../modules/authentication/biometrci/views/biometric_setup_screen.dart";
import "../modules/authentication/forgot_password/views/forgot_password_screen.dart";
import "../modules/authentication/login/views/components/biometric_login_screen.dart";
import "../modules/authentication/login/views/login_screen.dart";
import "../modules/authentication/reset_password/views/reset_password_screen.dart";
import "../modules/authentication/sign_up/views/components/signup_successfull_screen.dart";
import "../modules/authentication/sign_up/views/sign_up_screen.dart";
import "../modules/authentication/verify_account/views/verify_account_screen.dart";
import "../modules/dashboard/views/dashboard_screen.dart";
import "../modules/guarantor/add_guarantors/views/add_guarantors_screen.dart";
import "../modules/guarantor/guarantors/views/guarantors_screen.dart";
import "../modules/home/pay_bills/views/components/transaction_success_screen.dart";
import "../modules/home/pay_bills/views/pay_bills_screen.dart";
import "../modules/home/transaction_receipt/state/transaction_receipt_state.dart";
import "../modules/home/transaction_receipt/views/components/transaction_receipt_widget.dart";
import "../modules/home/transaction_receipt/views/transaction_receipt_screen.dart";
import "../modules/home/transfer_funds/views/transfer_funds_screen.dart";
import "../modules/home/transfer_funds/views/transferfunds_flow/funds_transfer_flow.dart";
import "../modules/home/transfer_summary/views/transfer_summary_screen.dart";
import "../modules/home/wallet_transaction_history/views/components/analysis/views/transactions_analysis_screen.dart";
import "../modules/home/wallet_transaction_history/views/components/updated/wallet_transaction_history_screen.dart";
import "../modules/home/wallet_transaction_history/views/wallet_transaction_history_screen.dart";
import "../modules/invest/enter_amount/views/enter_amount_screen.dart";
import "../modules/invest/investment_screen/investment_screen.dart";
import "../modules/invest/lend_with_tradelenda/lend_with_tradelenda/views/invest_payment_screen.dart";
import "../modules/invest/lend_with_tradelenda/lend_with_tradelenda/views/lend_with_tradelenda_screen.dart";
import "../modules/invest/payment_summary/views/payment_summary_screen.dart";
import "../modules/invest/save_with_arm/views/save_with_arm_screen.dart";
import "../modules/invest/transaction_successful/views/transaction_successful_screen.dart";
import "../modules/loan/loan/views/components/loan_history_screen.dart";
import "../modules/loan/loan_transaction/views/loan_transaction_screen.dart";
import "../modules/loan/request_new_loan/views/request_new_loan_screen.dart";
import "../modules/more/more/views/tawk_view.dart";
import "../modules/more/security/views/security_screen.dart";
import "../modules/more/set_transaction_pin/views/components/onbaord_success_screen.dart";
import "../modules/more/set_transaction_pin/views/set_transaction_pin_screen.dart";
import "../modules/more/transaction_pin/views/transaction_pin_screen.dart";
import "../modules/more/wallet_settings/views/wallet_settings_screen.dart";
import "../modules/notification/views/notification_screen.dart";
import "../modules/onboarding/views/onboarding_screen.dart";
import "../modules/profiles/account_type/views/account_type_screen.dart";
import "../modules/profiles/add_documents/views/add_documents_screen.dart";
import "../modules/profiles/bank_details/views/bank_details_screen.dart";
import "../modules/profiles/business_details/views/business_details_screen.dart";
import "../modules/profiles/bvn_validation/views/bvn_validation_screen.dart";
import "../modules/profiles/complete_your_profile/views/complete_your_profile_screen.dart";
import "../modules/profiles/identity_verification/views/components/processing_selfie_camera.dart";
import "../modules/profiles/identity_verification/views/components/selfie_capture_complete_screen.dart";
import "../modules/profiles/identity_verification/views/identity_verification_screen.dart";
import "../modules/profiles/next_of_kin_info/views/next_of_kin_info_screen.dart";
import "../modules/profiles/personal_info/views/personal_info_screen.dart";
import "../modules/splash/views/splash_screen.dart";
import "../modules/unkown/views/unkown_screen.dart";
import "../services/api/models/transfer/get_alltransactions_response.dart";
import "../services/api/models/transfer/get_transfer_transaction_history_response.dart";
import "../services/api/models/transfer/transfer_request.dart";

final navigatorKey = GlobalKey<NavigatorState>();
// final navigator = navigatorKey.currentState!;
// ✅ Do this instead:
NavigatorState get navigator => navigatorKey.currentState!;

class RouteConfig {
  // this is a singleton class
  RouteConfig._();
  static final RouteConfig _instance = RouteConfig._();
  factory RouteConfig() => _instance;

  /// this is called when an unkown route is passed to the stack
  Route<dynamic>? onUnknownRoute(RouteSettings settings) {
    var routeName = UnkownScreen.routeName;
    return CupertinoPageRoute(builder: routes[routeName]!, settings: settings);
  }

  Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    var route = routes[settings.name]!;
    return CupertinoPageRoute(builder: route, settings: settings);
  }

  /// a map of all the routes for this application
  Map<String, Widget Function(BuildContext)> get routes => {
        UnkownScreen.routeName: (_) => const UnkownScreen(),
        SplashScreen.routeName: (_) => const SplashScreen(),
        OnboardingScreen.routeName: (_) => const OnboardingScreen(),
        SignUpScreen.routeName: (_) => const SignUpScreen(),
        LoginScreen.routeName: (_) => const LoginScreen(),
        VerifyAccountScreen.routeName: (_) => const VerifyAccountScreen(),
        ForgotPasswordScreen.routeName: (_) => const ForgotPasswordScreen(),
        ResetPasswordScreen.routeName: (_) => const ResetPasswordScreen(),
        CompleteYourProfileScreen.routeName: (_) =>
            const CompleteYourProfileScreen(),
        PersonalInfoScreen.routeName: (_) => const PersonalInfoScreen(),
        NextOfKinInfoScreen.routeName: (_) => const NextOfKinInfoScreen(),
        BvnValidationScreen.routeName: (_) => const BvnValidationScreen(),
        BusinessDetailsScreen.routeName: (_) => const BusinessDetailsScreen(),
        DashboardScreen.routeName: (_) => const DashboardScreen(),
        WalletSettingsScreen.routeName: (_) => const WalletSettingsScreen(),
        SecurityScreen.routeName: (_) => const SecurityScreen(),
        TransactionPinScreen.routeName: (_) => const TransactionPinScreen(),
        SaveWithArmScreen.routeName: (_) => const SaveWithArmScreen(),
        EnterAmountScreen.routeName: (_) => const EnterAmountScreen(),
        PaymentSummaryScreen.routeName: (_) => const PaymentSummaryScreen(),
        TransactionSuccessfulScreen.routeName: (_) =>
            const TransactionSuccessfulScreen(),
        RequestNewLoanScreen.routeName: (_) => const RequestNewLoanScreen(),
        LoanTransactionScreen.routeName: (_) => const LoanTransactionScreen(),
        TransferFundsScreen.routeName: (_) => const TransferFundsScreen(),
        PayBillsScreen.routeName: (_) => const PayBillsScreen(),
        TransferSummaryScreen.routeName: (_) => const TransferSummaryScreen(),
        TransactionDetailsScreen.routeName: (ctx) {
          final args = ModalRoute.of(ctx)!.settings.arguments;
          log("Navigating to TransactionDetailsScreen with args: $args");
          if (args is AllTransaction) {
            return TransactionDetailsScreen.fromTransaction(args);
          } else if (args is TransferRequest) {
            return TransactionDetailsScreen.fromRequest(args);
          } else {
            throw Exception(
              "Invalid arguments for TransactionDetailsScreen: $args",
            );
          }
        },
        WalletTransactionHistoryScreen.routeName: (_) =>
            const WalletTransactionHistoryScreen(),
        AccountTypeScreen.routeName: (_) => const AccountTypeScreen(),
        SetTransactionPinScreen.routeName: (ctx) {
          final args = ModalRoute.of(ctx)!.settings.arguments! as bool;
          return SetTransactionPinScreen(isConfirmation: args);
        },
        BankDetailsScreen.routeName: (_) => const BankDetailsScreen(),
        AddDocumentsScreen.routeName: (_) => const AddDocumentsScreen(),
        GuarantorsScreen.routeName: (_) => const GuarantorsScreen(),
        AddGuarantorsScreen.routeName: (_) => const AddGuarantorsScreen(),
        LoanHistoryScreen.routeName: (_) => const LoanHistoryScreen(),
        InvestmentPaymentSummaryScreen.routeName: (_) =>
            const InvestmentPaymentSummaryScreen(),
        InvestmentPlansScreen.routeName: (context) {
          final args = ModalRoute.of(context)!.settings.arguments! as bool;
          return InvestmentPlansScreen(isArm: args);
        },
        SignupSuccessfulScreen.routeName: (_) => const SignupSuccessfulScreen(),
        PhotoCaptureScreen.routeName: (_) => const PhotoCaptureScreen(),
        ProcessingSelfieScreen.routeName: (_) => const ProcessingSelfieScreen(),
        SelfieCaptureCompleteScreen.routeName: (_) =>
            const SelfieCaptureCompleteScreen(),
        // BillTransactionSuccessScreen.routeName: (_) =>
        //     const BillTransactionSuccessScreen(),
        BillTransactionSuccessScreen.routeName: (context) {
          final args = ModalRoute.of(context)?.settings.arguments;
          return const BillTransactionSuccessScreen();
        },

        BiometricSetupScreen.routeName: (_) => const BiometricSetupScreen(),
        BiometricLoginScreen.routeName: (_) => const BiometricLoginScreen(),
        TransferFlowScreen.routeName: (_) => const TransferFlowScreen(),
        TransactionReceiptShareScreen.routeName: (ctx) {
          final args = ModalRoute.of(ctx)!.settings.arguments!
              as TransactionReceiptState;
          return TransactionReceiptShareScreen(state: args);
        },
        InvestmentDetailsScreen.routeName: (_) =>
            const InvestmentDetailsScreen(),

        OnboardFlowSuccessfulScreen.routeName: (_) =>
            const OnboardFlowSuccessfulScreen(),

        TawkChatScreen.routeName: (_) => const TawkChatScreen(),
        NotificationsScreen.routeName: (_) => const NotificationsScreen(),
        UpdatedWalletTransactionHistoryScreen.routeName: (_) =>
            const UpdatedWalletTransactionHistoryScreen(),
        TransactionAnalysisScreen.routeName: (_) =>
            const TransactionAnalysisScreen(),
        // ... other routes
      };
}
