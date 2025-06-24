// ignore_for_file: avoid_dynamic_calls, do_not_use_environment
// ignore_for_file: avoid_dynamic_calls, do_not_use_environment

import "dart:developer";
import "dart:io";
import "dart:io";

import "package:dio/dio.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../env.dart";
import "../../reuseable/models/error_model.dart";
import "../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../firebase/firebase_service.dart";
import "definition/api_definition.dart";
import "dio/dio_provider.dart";
import "models/business_profile/create_business_profile_request.dart";
import "models/business_profile/get_business_profile_response.dart";
import "models/bvn/bvn_request.dart";
import "models/bvn/bvn_response.dart";
import "models/get_banks_response.dart";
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
import "models/profile/add_bank_details_request.dart";
import "models/profile/add_documents_request.dart";
import "models/profile/create_next_of_kin_request.dart";
import "models/get_banks_response.dart";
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
import "models/profile/add_bank_details_request.dart";
import "models/profile/add_documents_request.dart";
import "models/profile/create_next_of_kin_request.dart";
import "models/profile/create_profile_request.dart";
import "models/profile/get_profile_response.dart";
import "models/profile/update_profile_request.dart";
import "models/profile/update_profile_request.dart";
import "models/send_otp/send_otp_request.dart";
import "models/send_otp/send_otp_response.dart";
import "models/transaction_pin/check_pin_response.dart";
import "models/transaction_pin/create_pin_request.dart";
import "models/transaction_pin/create_pin_response.dart";
import "models/transfer/get_beneficiary_account_response.dart";
import "models/transfer/get_sender_account_response.dart";
import "models/transfer/get_transfer_transaction_history_response.dart";
import "models/transfer/transfer_request.dart";
import "models/transfer/transfer_response.dart";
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

  String get _sterilizer => String.fromEnvironment(
        "STERILIZER_TOKEN",
        defaultValue: localSterilizer,
      );

  Future<T> _guard<T>(Future<T> Function() future, [String? errorMsg]) async {
    try {
      return await future();
    } on DioException catch (error, stackTrace) {
      var res = error.response?.data;
      log(res.toString());
      log(error.toString(), stackTrace: stackTrace);
      if (res is String) {
        var d = ErrorModel.fromRawJson(res);
        log(d.toString());
        throw TradeLendaException(errorMsg ?? d.message);
        throw TradeLendaException(errorMsg ?? d.message);
        // throw Exception(res);
      } else {
        throw TradeLendaException(errorMsg ?? res["message"]);
        throw TradeLendaException(errorMsg ?? res["message"]);
      }
    } catch (error, stackTrace) {
      log("🔴 Non-Dio Exception in _guard:");
      log("UNEXPECTED ERROR CAUGHT");
      log("Error: $error");
      log("StackTrace: $stackTrace");
      throw TradeLendaException(errorMsg ?? "An Unexpected Error Occured");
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

  Future<CheckPinResponse> checkTransactionPin({String? errorMsg}) async {
    return _guard<CheckPinResponse>(
      () async {
        var response = await _apiDefinition.checkTransactionPin(await _token);
        return response;
      },
      errorMsg,
    );
  Future<CheckPinResponse> checkTransactionPin({String? errorMsg}) async {
    return _guard<CheckPinResponse>(
      () async {
        var response = await _apiDefinition.checkTransactionPin(await _token);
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
          _sterilizer,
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
        return _apiDefinition.createGuarantors(await _token, _sterilizer, body);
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
          _sterilizer,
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
        return _apiDefinition.createGuarantors(await _token, _sterilizer, body);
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
}
