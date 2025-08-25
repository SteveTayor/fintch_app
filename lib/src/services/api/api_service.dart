// ignore_for_file: avoid_dynamic_calls, do_not_use_environment, require_trailing_commas
// ignore_for_file: avoid_dynamic_calls, do_not_use_environment

import "dart:developer";
import "dart:io";

import "package:dio/dio.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../env.dart";
import "../../reuseable/models/error_model.dart";
import "../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../../reuseable/utils/show_error.dart";
import "../firebase/firebase_service.dart";
import "definition/api_definition.dart";
import "dio/dio_provider.dart";
import "models/base/base_model_response.dart";
import "models/bills/airtime_topup/airtime_provider_request.dart";
import "models/bills/airtime_topup/get_airtimetop_up_response.dart";
import "models/bills/airtime_topup/purchase_airtime_request.dart";
import "models/bills/airtime_topup/purchase_airtime_response.dart";
import "models/bills/cabletv/cabletv_provider_response.dart";
import "models/bills/cabletv/cabletv_request.dart";
import "models/bills/electricity/electricity_provider_request.dart";
import "models/bills/electricity/electricity_response.dart";
import "models/bills/get_all_provider_products_response.dart";
import "models/bills/meter/validate_meternumber_request.dart";
import "models/bills/meter/validate_meternumber_response.dart";
import "models/bills/mobile_data/mobile_data_provider_request.dart";
import "models/bills/mobile_data/mobile_data_provider_response.dart";
import "models/bills/provider_product_request.dart";
import "models/business_profile/create_business_profile_request.dart";
import "models/business_profile/get_business_profile_response.dart";
import "models/bvn/bvn_request.dart";
import "models/bvn/bvn_response.dart";
import "models/e-statement/e_statement_response.dart";
import "models/get_banks_response.dart";
import "models/increase_user_limit/increase_user_transaction_limit_request.dart";
import "models/increase_user_limit/transaction_limit_response.dart";
import "models/investment/create_investment_request.dart";
import "models/investment/get_active_investment.dart";
import "models/investment/get_all_investment_plans.dart";
import "models/investment/get_all_lenda_investment_response.dart";
import "models/investment/get_otp_for_investment_request.dart";
import "models/investment/get_single_investment_response.dart";
import "models/investment/redeem_investment_request.dart";
import "models/investment/topup_investment_request.dart";
import "models/investment/create_investment_response.dart";
import "models/loan/apply_for_loan_request.dart";
import "models/loan/apply_for_loan_response.dart";
import "models/loan/create_guarantor_request.dart";
import "models/loan/get_loan_balance_response.dart";
import "models/loan/get_loan_by_id_response.dart";
import "models/loan/get_loan_details_response.dart";
import "models/loan/get_loan_statistics_response.dart";
import "models/loan/get_loan_summary_response.dart";
import "models/loan/guarantor_model.dart";
import "models/loan/loan_record_model.dart";
import "models/notification/get_all_paginated_notifications_response.dart";
import "models/notification/get_notification_by_id_response.dart";
import "models/notification/mark_all_as_read_response.dart";
import "models/notification/mark_notification_as_read_response.dart";
import "models/notification/save_user_token_response.dart";
import "models/profile/add_bank_details_request.dart";
import "models/profile/add_documents_request.dart";
import "models/profile/create_next_of_kin_request.dart";
import "models/profile/create_profile_request.dart";
import "models/profile/get_beneficiaries_response.dart";
import "models/profile/get_profile_response.dart";
import "models/profile/update_profile_request.dart";
import "models/send_otp/send_otp_request.dart";
import "models/send_otp/send_otp_response.dart";
import "models/transaction_pin/check_pin_response.dart";
import "models/transaction_pin/create_pin_request.dart";
import "models/transaction_pin/create_pin_response.dart";
import "models/transaction_pin/reset_pin_request.dart";
import "models/transfer/get_alltransactions_response.dart";
import "models/transfer/get_beneficiary_account_response.dart";
import "models/transfer/get_sender_account_response.dart";
import "models/transfer/get_transfer_transaction_history_response.dart";
import "models/transfer/transfer_request.dart";
import "models/transfer/transfer_response.dart";
import "models/update_firebase_phone/update_firebase_phone_request.dart";
import "models/update_firebase_phone/update_firebase_phone_response.dart";
import "models/verify_otp/verify_otp_request.dart";
import "models/verify_otp/verify_otp_response.dart";
import "models/wallet/get_wallet_balance_response.dart";
import "models/wallet/get_wallet_response.dart";

final apiServiceProvider = Provider<ApiService>(
  (ref) {
    var apiDefinition = ApiDefinition(ref.read(dioProvider));
    return ApiService(apiDefinition);
  },
);

class ApiService {
  final ApiDefinition _apiDefinition;

  const ApiService(this._apiDefinition);

  Future<String> get _token async =>
      "Bearer ${await FirebaseService.instance.token}";

  String get _sterilizer => const String.fromEnvironment(
        "STERILIZER_TOKEN",
        defaultValue: localSterilizer,
      );

  Future<T> _guard<T>(Future<T> Function() future, [String? errorMsg]) async {
    try {
      final result = await future();

      // ✅ Check if result is a Map with "error" key before model parsing
      // ✅ Handle API returning { "error": true, "message": "..."}
      if (result is Map<String, dynamic>) {
        if (result["error"] == true) {
          final msg = result["message"];
          if (msg is String && msg.isNotEmpty && !_looksLikeHtml(msg)) {
            throw TradeLendaException(msg);
          } else {
            throw TradeLendaException(errorMsg ?? "Operation failed.");
          }
        }
      }
      return result;
    } on TradeLendaException {
      // ✅ Already a user-friendly message, don't overwrite it
      rethrow;
    } on DioException catch (error, stackTrace) {
      // Timeout handling
      final res = error.response?.data;
      final statusCode = error.response?.statusCode;
      log(res.toString());
      log(error.toString(), stackTrace: stackTrace);
      if (error.type == DioExceptionType.connectionTimeout ||
          error.type == DioExceptionType.sendTimeout ||
          error.type == DioExceptionType.receiveTimeout) {
        throw TradeLendaException("Connection timed out. Please try again.");
      }

      // No internet (fallback – should be caught earlier by ConnectivityInterceptor)
      if (error.type == DioExceptionType.unknown &&
          error.error is SocketException) {
        throw TradeLendaException(
          "No internet connection. Please check your network and try again.",
        );
      }

      // === Prefer API message if valid ===
      if (res is Map<String, dynamic> && res["message"] is String) {
        final msg = res["message"] as String;
        if (msg.isNotEmpty && !_looksLikeHtml(msg)) {
          throw TradeLendaException(msg);
        }
      }

      // === STATUS CODE SPECIFIC HANDLING ===
      if (statusCode == 401) {
        // Token expired → auto logout
        await FirebaseService.instance.logout();
        throw TradeLendaException("Session expired. Please log in again.");
      }

      if (statusCode == 403 || statusCode == 404) {
        if (res is Map<String, dynamic> && res["message"] != null) {
          throw TradeLendaException(res["message"]);
        }
        if (statusCode == 403) {
          throw TradeLendaException(
              "You don’t have permission for this action.");
        }
        if (statusCode == 404) {
          throw TradeLendaException("The requested resource was not found.");
        }
      }
      // if (statusCode == 429) {
      //   const message = "Too many requests. Please wait a moment.";
      //   showError(message); // optional toast/snackbar
      //   // throw TradeLendaException(message);
      // }

      if (statusCode == 500 ||
          statusCode == 502 ||
          statusCode == 503 ||
          statusCode == 504) {
        throw TradeLendaException(
          "Our servers are currently unavailable. Please try again shortly.",
        );
      }

      // === RESPONSE PARSING ===
      if (res is String) {
        try {
          final parsed = ErrorModel.fromRawJson(res);
          if (parsed.message.contains("Too many requests") ||
              parsed.message.contains("ThrottlerException:")) {
            throw TradeLendaException("Too many requests.");
          } else {
            throw TradeLendaException(errorMsg ?? parsed.message);
          }
        } on FormatException catch (_) {
          throw TradeLendaException(
            errorMsg ??
                "Sorry, we couldn’t complete your request due to a server issue. Please try again shortly.",
          );
        }
      }

      if (res is Map<String, dynamic> && res["message"] != null) {
        throw TradeLendaException(errorMsg ?? res["message"] as String);
      }

      // Generic badResponse handling
      if (error.type == DioExceptionType.badResponse) {
        throw TradeLendaException(
          errorMsg ?? "Unexpected server response. Please try again.",
        );
      }

      // If the server returned a Map
      if (res is Map<String, dynamic> && res["message"] != null) {
        throw TradeLendaException(errorMsg ?? res["message"] as String);
      }

      // Fallback for anything else
      throw TradeLendaException(
        errorMsg ??
            "Something went wrong. Please check your connection and try again.",
      );
    } catch (error, stackTrace) {
      log("Unexpected Error: $error", stackTrace: stackTrace);
      debugPrint("Unexpected Error: $error, stackTrace${stackTrace} ");
      throw TradeLendaException(
        "An unexpected error occurred. Please try again.",
      );
    }
  }

  Future<UpdateFirebasePhoneRespnse> updateFirebasePhone(
    String phoneNumber,
    String uuid, {
    String? errorMsg,
  }) async {
    return _guard<UpdateFirebasePhoneRespnse>(
      () async {
        var response = await _apiDefinition.updateFirebasePhone(
          await _token,
          UpdateFirebasePhoneRequest(phoneNumber: phoneNumber, uuid: uuid),
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<SendOtpResponse> sendOtp({
    required String email,
    required String firstName,
    required String phoneNumber,
    required String uuid,
    String? errorMsg,
  }) async {
    return _guard<SendOtpResponse>(
      () async {
        var response = await _apiDefinition.sendOtp(
          await _token,
          SendOtpRequest(
            email: email,
            firstName: firstName,
            phoneNumber: phoneNumber,
            uuid: uuid,
          ),
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<VerifyOtpResponse> verifyOtp({
    required String otpCode,
    required String uuid,
    String? errorMsg,
  }) async {
    return _guard<VerifyOtpResponse>(
      () async {
        var response = await _apiDefinition.verifyOtp(
          await _token,
          VerifyOtpRequest(
            otpCode: otpCode,
            uuid: uuid,
          ),
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<BvnResponse> validateBvn(String bvn, {String? errorMsg}) async {
    return _guard<BvnResponse>(
      () async {
        var response = await _apiDefinition.validateBvn(
          await _token,
          BvnRequest(bvn: bvn),
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<void> createProfile(
    CreateProfileRequest profile, {
    String? errorMsg,
  }) async {
    return _guard<void>(
      () async {
        var response = await _apiDefinition.createProfile(
          await _token,
          profile,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<void> updateProfile(
    UpdateProfileRequest profile, {
    String? errorMsg,
  }) async {
    return _guard<void>(
      () async {
        var response = await _apiDefinition.updateProfile(
          await _token,
          profile,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<void> createNextOfKin(
    CreateNextOfKinRequest nextOfKin, {
    String? errorMsg,
  }) async {
    return _guard<void>(
      () async {
        var response = await _apiDefinition.createNextOfKin(
          await _token,
          nextOfKin,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<GetProfileResponse> getProfile({String? errorMsg}) async {
    return _guard<GetProfileResponse>(
      () async {
        var response = await _apiDefinition.getProfile(await _token);
        return response;
      },
      errorMsg,
    );
  }

  Future<GetBusinessProfileResponse> getBusinessProfile({
    String? errorMsg,
  }) async {
    return _guard<GetBusinessProfileResponse>(
      () async {
        var response = await _apiDefinition.getBusinessProfile(await _token);
        return response;
      },
      errorMsg,
    );
  }

  Future<CreatePinResponse> createTransactionPin(
    String pin, {
    String? errorMsg,
  }) async {
    return _guard<CreatePinResponse>(
      () async {
        var response = await _apiDefinition.createTransactionPin(
          await _token,
          CreatePinRequest(newPin: pin, confirmPin: pin),
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<CreatePinResponse> changeTransactionPin(
    String oldPin,
    String pin, {
    String? errorMsg,
  }) async {
    return _guard<CreatePinResponse>(
      () async {
        var response = await _apiDefinition.changeTransactionPin(
          await _token,
          ChangePinRequest(oldPin: oldPin, newPin: pin, confirmPin: pin),
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<CheckPinResponse> checkTransactionPin({String? errorMsg}) async {
    return _guard<CheckPinResponse>(
      () async {
        var response = await _apiDefinition.checkTransactionPin(await _token);
        return response;
      },
      errorMsg,
    );
  }

  Future<CreatePinResponse> resetTransactionPin({String? errorMsg}) async {
    return _guard<CreatePinResponse>(
      () async {
        var response = await _apiDefinition.resetTransactionPin(await _token);
        return response;
      },
      errorMsg,
    );
  }

  Future<void> createBusinessProfile(
    CreateBusinessProfileRequest request, {
    String? errorMsg,
  }) async {
    return _guard<void>(
      () async {
        var response = await _apiDefinition.createBusinessProfile(
          await _token,
          request,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<void> createWallet({String? errorMsg}) async {
    return _guard<void>(
      () async {
        await _apiDefinition.createWallet(await _token, _sterilizer);
      },
      errorMsg,
    );
  }

  Future<GetWalletResponse> getWallet({String? errorMsg}) async {
    return _guard<GetWalletResponse>(
      () async {
        var response = await _apiDefinition.getWallet(
          await _token,
          _sterilizer,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<GetWalletBalanceResponse> getWalletBalance(
    String accountNumber, {
    String? errorMsg,
  }) async {
    return _guard<GetWalletBalanceResponse>(
      () async {
        var response = await _apiDefinition.getWalletBalance(
          await _token,
          _sterilizer,
          accountNumber,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<GetBanksResponse> getBanks({String? errorMsg}) async {
    return _guard<GetBanksResponse>(
      () async {
        var response = await _apiDefinition.getBanks();
        return response;
      },
      errorMsg,
    );
  }

  Future<GetSenderAccountResponse> getSenderAccount(
    String accountNumber, {
    String? errorMsg,
  }) async {
    return _guard<GetSenderAccountResponse>(
      () async {
        var response = await _apiDefinition.getSenderAccount(
          await _token,
          _sterilizer,
          accountNumber,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<GetBeneficiaryAccountResponse> getBeneficiaryAccount({
    required String accountNumber,
    required String bankCode,
    required String transferType,
    String? errorMsg,
  }) async {
    return _guard<GetBeneficiaryAccountResponse>(
      () async {
        var response = await _apiDefinition.getBeneficiaryAccount(
          await _token,
          _sterilizer,
          accountNumber,
          bankCode,
          transferType,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<TransferResponse> transfer(
    TransferRequest request, {
    String? errorMsg,
  }) async {
    return _guard<TransferResponse>(
      () async {
        var response =
            await _apiDefinition.transfer(await _token, _sterilizer, request);
        return response;
      },
      errorMsg,
    );
  }

  Future<GetLoanBalanceResponse> getLoanBalance({String? errorMsg}) async {
    return _guard<GetLoanBalanceResponse>(
      () async {
        var response = await _apiDefinition.getLoanBalance(
          await _token,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<GetLoanDetailsResponse?> getLoanDetails({String? errorMsg}) async {
    return _guard<GetLoanDetailsResponse?>(
      () async {
        var response = await _apiDefinition.getLoanDetails(
          await _token,
          _sterilizer,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<void> addBankDetails({
    required AddBankDetailsRequest body,
    String? errorMsg,
  }) async {
    return _guard<void>(
      () async {
        await _apiDefinition.addBankDetails(
          await _token,
          _sterilizer,
          body,
        );
      },
      errorMsg,
    );
  }

  Future<String> uploadLivenessCheckDocument({
    required String docType,
    required File file,
    String? errorMsg,
  }) async {
    return _guard<String>(
      () async {
        var response =
            // await _apiDefinition.uploadLivenessDocument(
            //   await _token,
            //   _sterilizer,
            //   docType: docType,
            //   file: file,
            await _apiDefinition.uploadLivenessDocument(
          await _token,
          _sterilizer,
          documentName: "livenessImage",
          file: file,
          path: "livenessImage", // ✅ Required in body
        );
        return response.data == null
            ? throw response.message
            : response.data!.url;
      },
      errorMsg,
    );
  }

  Future<String> uploadJpegDocument({
    required String docType,
    required File file,
    String? errorMsg,
  }) async {
    return _guard<String>(
      () async {
        var response = await _apiDefinition.uploadJpegDocument(
          await _token,
          _sterilizer,
          docType: docType,
          file: file,
        );
        return response.data == null
            // ignore: only_throw_errors
            ? throw response.message
            : response.data!.url;
      },
      errorMsg,
    );
  }

  Future<String> uploadJpgDocument({
    required String docType,
    required File file,
    String? errorMsg,
  }) async {
    return _guard<String>(
      () async {
        var response = await _apiDefinition.uploadJpgDocument(
          await _token,
          _sterilizer,
          docType: docType,
          file: file,
        );
        return response.data == null
            // ignore: only_throw_errors
            ? throw response.message
            : response.data!.url;
      },
      errorMsg,
    );
  }

  Future<String> uploadPngDocument({
    required String docType,
    required File file,
    String? errorMsg,
  }) async {
    return _guard<String>(
      () async {
        var response = await _apiDefinition.uploadPngDocument(
          await _token,
          _sterilizer,
          docType: docType,
          file: file,
        );
        return response.data == null
            // ignore: only_throw_errors
            ? throw response.message
            : response.data!.url;
      },
      errorMsg,
    );
  }

  Future<String> uploadPdfDocument({
    required String docType,
    required File file,
    String? errorMsg,
  }) async {
    return _guard<String>(
      () async {
        var response = await _apiDefinition.uploadPdfDocument(
          await _token,
          _sterilizer,
          docType: docType,
          file: file,
        );
        return response.data == null
            // ignore: only_throw_errors
            ? throw response.message
            : response.data!.url;
      },
      errorMsg,
    );
  }

  Future<void> saveDocuments(
    AddDocumentsRequest body, {
    String? errorMsg,
  }) async {
    return _guard<void>(
      () async {
        await _apiDefinition.saveDocuments(await _token, _sterilizer, body);
      },
      errorMsg,
    );
  }

  Future<List<GuarantorModel>> getGuarantors({String? errorMsg}) async {
    return _guard<List<GuarantorModel>>(
      () async {
        return _apiDefinition.getGuarantors(await _token, _sterilizer);
      },
      errorMsg,
    );
  }

  Future<void> createGuarantors(
    CreateGuarantorRequest body, {
    String? errorMsg,
  }) async {
    return _guard<void>(
      () async {
        return _apiDefinition.createGuarantors(await _token, body);
      },
      errorMsg,
    );
  }

  Future<GetLoanStatisticsResponse> getLoanStatistics({
    String? errorMsg,
  }) async {
    return _guard<GetLoanStatisticsResponse>(
      () async {
        return _apiDefinition.getLoanStatistics(await _token, _sterilizer);
      },
      errorMsg,
    );
  }

  Future<List<LoanRecordModel>> getLoans({
    String? errorMsg,
  }) async {
    return _guard<List<LoanRecordModel>>(
      () async {
        return _apiDefinition.getLoans(await _token, _sterilizer);
      },
      errorMsg,
    );
  }

  Future<GetLoanByIdResponse?> getLoanById(
    String id, {
    String? errorMsg,
  }) async {
    return _guard<GetLoanByIdResponse?>(
      () async {
        return _apiDefinition.getLoanById(await _token, _sterilizer, id);
      },
      errorMsg,
    );
  }

  Future<GetSingleInvestmentResponse?> getSingleInvestment(String id,
      {String? errorMsg}) async {
    return _guard<GetSingleInvestmentResponse?>(() async {
      return _apiDefinition.getSingleInvestment(
        await _token,
        _sterilizer,
        id,
      );
    }, errorMsg);
  }

  Future<void> acceptLoanOffer(
    String id, {
    String? errorMsg,
  }) async {
    return _guard<void>(
      () async {
        return _apiDefinition.acceptLoanOffer(await _token, _sterilizer, id);
      },
      errorMsg,
    );
  }

  Future<TransferTransactions> getTransferTransactionHistory({
    int page = 0,
    int limit = 10,
    String? errorMsg,
  }) async {
    return _guard<TransferTransactions>(
      () async {
        var res = await _apiDefinition.getTransferTransactionHistory(
          await _token,
          _sterilizer,
          page,
          limit,
        );
        return res.transactions;
      },
      errorMsg,
    );
  }

  Future<GetAllTransactionsResponse> getAllTransactionHistory({
    String? errorMsg,
  }) async {
    return _guard<GetAllTransactionsResponse>(
      () async {
        var res = await _apiDefinition.getAllTransactionHistory(
          await _token,
          _sterilizer,
        );
        return res;
      },
      errorMsg,
    );
  }

  Future<ApplyForLoanResponse> applyForLoan(
    ApplyForLoanRequest body, {
    String? errorMsg,
  }) async {
    return _guard<ApplyForLoanResponse>(
      () async {
        var res = await _apiDefinition.applyForLoan(
          await _token,
          _sterilizer,
          body,
        );
        return res!;
      },
      errorMsg,
    );
  }

  Future<GetLoanSummaryResponse> getLoanSummary({
    required String amount,
    required String tenor,
    required String type,
    String? errorMsg,
  }) async {
    return _guard<GetLoanSummaryResponse>(
      () async {
        var res = await _apiDefinition.getLoanSummary(
          await _token,
          _sterilizer,
          amount,
          tenor,
          type,
        );
        return res;
      },
      errorMsg,
    );
  }

  Future<List<GetAllLendaInvestmentsPlanResponse>> getAllLendaInvestmentPlans(
      {String? errorMsg}) async {
    return _guard<List<GetAllLendaInvestmentsPlanResponse>>(
      () async {
        var response = await _apiDefinition.getAllLendaInvestmentPlans(
          await _token,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<List<GetAllUserBeneficiaryResponse>> getAllBeneficiaries({
    required String type,
    String? errorMsg,
  }) async {
    return _guard<List<GetAllUserBeneficiaryResponse>>(
      () async {
        var response = await _apiDefinition.getAllBeneficiaries(
          await _token,
          type,
        );
        return response;
      },
      errorMsg ?? "Failed to fetch beneficiaries",
    );
  }

  Future<GetAllUserBeneficiaryResponse> getSingleBeneficiary({
    required String accountNumber,
    String? errorMsg,
  }) async {
    return _guard<GetAllUserBeneficiaryResponse>(
      () async {
        var response = await _apiDefinition.getSingleBeneficiary(
          await _token,
          accountNumber,
        );
        return response;
      },
      errorMsg ?? "Failed to fetch beneficiary details",
    );
  }

  Future<List<GetAllLendaInvestmentsPerUserResponse>>
      getAllLendwithInvestmentForUser({String? errorMsg}) async {
    return _guard<List<GetAllLendaInvestmentsPerUserResponse>>(
      () async {
        var response = await _apiDefinition.getAllLendaInvestmentPerUser(
          await _token,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<GetActiveInvestmentResponse> getActiveInvestment(
      {String? errorMsg}) async {
    return _guard<GetActiveInvestmentResponse>(
      () async {
        var response = await _apiDefinition.getUsersActiveInvestment(
          await _token,
        );
        return response;
      },
      errorMsg,
    );
  }

  Future<CreateInvestmentResponse> createInvestment(
    CreateLendaInvestmentRequest body, {
    String? errorMsg,
  }) async {
    return _guard<CreateInvestmentResponse>(
      () async {
        var response =
            await _apiDefinition.createLendaInvestment(await _token, body);
        return response;
      },
      errorMsg,
    );
  }

  Future<IncreaseUserTransactionLimitResponse> increaseUserLimitforTransaction(
    IncreaseUserTransactionLimitRequest body, {
    String? errorMsg,
  }) async {
    return _guard<IncreaseUserTransactionLimitResponse>(
      () async {
        return _apiDefinition.increaseUserTransactionLimit(await _token, body);
      },
      errorMsg,
    );
  }

  /// Fetch available airtime providers
  Future<AirtimeProviderResponse> fetchAirtimeProviders(
    AirtimeProviderRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.fetchAirtimeProviders(await _token, body);
      },
      errorMsg,
    );
  }

  /// Fetch all bill products for a provider
  Future<GetAllBillProviderResponse> fetchAllProductProvider(
    ProviderProductRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.fetchAllProductProvider(await _token, body);
      },
      errorMsg,
    );
  }

  /// Fetch mobile data providers
  Future<MobileDataProviderResponse> fetchMobileDataProvider(
    MobileDataProviderRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.fetchMobileDataProvider(await _token, body);
      },
      errorMsg,
    );
  }

  /// Fetch electricity providers
  Future<ElectricityProviderResponse> fetchElectricityProviders(
    ElectricityProviderRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.fetchElectricityProviders(await _token, body);
      },
      errorMsg,
    );
  }

  /// Fetch Cable TV providers
  Future<CableTvProviderResponse> fetchCableTvProviders(
    CableTvProviderRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.fetchCableTvProviders(await _token, body);
      },
      errorMsg,
    );
  }

  /// Purchase airtime
  Future<ApiResponse> purchaseAirtimeProvider(
    PurchaseAnyProviderRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.purchaseAirtimeProvider(await _token, body);
      },
      errorMsg,
    );
  }

  /// Purchase mobile data
  Future<ApiResponse> purchaseMobileDataProvider(
    PurchaseAnyProviderRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.purchaseMobileData(await _token, body);
      },
      errorMsg,
    );
  }

  /// Purchase Cable TV subscription
  Future<ApiResponse> purchaseCableTvProvider(
    PurchaseAnyProviderRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.purchaseCableTvProvider(await _token, body);
      },
      errorMsg,
    );
  }

  Future<ApiResponse> getUtilityElectricityToken(
    String transactionRef, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.getUtilityToken(await _token, transactionRef);
      },
      errorMsg ?? "Failed to fetch electricity token",
    );
  }

  /// Purchase electricity
  Future<ApiResponse> purchaseElectricityProvider(
    PurchaseAnyProviderRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.purchaseElectricityProvider(await _token, body);
      },
      errorMsg,
    );
  }

  Future<ValidateMeterNumberResponse> validateMeterNumber(
    ValidateMeterNumberRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.validateMeterNumber(await _token, body);
      },
      errorMsg,
    );
  }

  Future<GenerateEstatementResponse> generateEstatement({
    required String startDate,
    required String endDate,
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.generateEstatement(
          await _token,
          _sterilizer,
          startDate,
          endDate,
        );
      },
      errorMsg,
    );
  }

  ///  OTP Request for topup investment
  Future<ApiResponse> getLendaOTP(
    GetOtpLendaInvestmentRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.getLendaOTP(await _token, body);
      },
      errorMsg,
    );
  }

  /// Redeem Investment Final Submission
  Future<ApiResponse> redeemLendaInvestment(
    RedeemLendaInvestmentRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.redeemLendaInvestment(await _token, body);
      },
      errorMsg,
    );
  }

  /// Top Up Lenda Investment
  Future<ApiResponse> topUpLendaInvestment(
    TopupLendaInvestmentRequest body, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.topUpLendaInvestment(await _token, body);
      },
      errorMsg,
    );
  }

  Future<GetAllNotificationsResponse> getNotifications({
    int page = 1,
    int limit = 20,
    String sort = "created_at desc",
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.getNotifications(
          await _token,
          _sterilizer,
          page,
          limit,
          sort,
        );
      },
      errorMsg ?? "Failed to fetch notifications",
    );
  }

  Future<GetNotificationByIdResponse> getNotificationById(
    String id, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.getNotificationById(
          await _token,
          _sterilizer,
          id,
        );
      },
      errorMsg ?? "Failed to fetch notification",
    );
  }

  Future<MarkNotificationAsReadResponse> markANotificationAsRead(
    String id, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.markNotificationAsRead(
          await _token,
          _sterilizer,
          id,
        );
      },
      errorMsg ?? "Failed to mark notification as read",
    );
  }

  Future<MarkAllAsReadResponse> markAllNotificationsRead({
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.markAllNotificationsAsRead(
          await _token,
          _sterilizer,
        );
      },
      errorMsg ?? "Failed to mark all notifications as read",
    );
  }

  Future<SaveUserTokenResponse> saveFcmToken(
    String fcmToken, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.saveFcmToken(
          await _token,
          _sterilizer,
          {"token": fcmToken},
        );
      },
      errorMsg ?? "Failed to save FCM token",
    );
  }

  Future<void> deleteFcmToken(
    String fcmToken, {
    String? errorMsg,
  }) async {
    return _guard(
      () async {
        return _apiDefinition.deleteFcmToken(
          await _token,
          fcmToken,
        );
      },
      errorMsg ?? "Failed to delete FCM token",
    );
  }
}

/// Helper: crude way to detect if a string looks like HTML/error dump
bool _looksLikeHtml(String text) {
  return text.contains("<html") ||
      text.contains("<!DOCTYPE") ||
      text.contains("<body") ||
      text.length > 500; // long stack traces / dumps
}
