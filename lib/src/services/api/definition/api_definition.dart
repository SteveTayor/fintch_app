import "dart:io";

import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../../configs/prefs/app_prefs.dart";
import "../models/base/base_model_response.dart";
import "../models/bills/airtime_topup/airtime_provider_request.dart";
import "../models/bills/airtime_topup/get_airtimetop_up_response.dart";
import "../models/bills/airtime_topup/purchase_airtime_request.dart";
import "../models/bills/airtime_topup/purchase_airtime_response.dart";
import "../models/bills/cabletv/cabletv_provider_response.dart";
import "../models/bills/cabletv/cabletv_request.dart";
import "../models/bills/electricity/electricity_provider_request.dart";
import "../models/bills/electricity/electricity_response.dart";
import "../models/bills/get_all_provider_products_response.dart";
import "../models/bills/meter/validate_meternumber_request.dart";
import "../models/bills/meter/validate_meternumber_response.dart";
import "../models/bills/mobile_data/mobile_data_provider_request.dart";
import "../models/bills/mobile_data/mobile_data_provider_response.dart";
import "../models/bills/provider_product_request.dart";
import "../models/business_profile/create_business_profile_request.dart";
import "../models/business_profile/get_business_profile_response.dart";
import "../models/bvn/bvn_request.dart";
import "../models/bvn/bvn_response.dart";
import "../models/e-statement/e_statement_response.dart";
import "../models/get_banks_response.dart";
import "../models/increase_user_limit/increase_user_transaction_limit_request.dart";
import "../models/increase_user_limit/transaction_limit_response.dart";
import "../models/investment/create_investment_request.dart";
import "../models/investment/get_active_investment.dart";
import "../models/investment/get_all_investment_plans.dart";
import "../models/investment/get_all_lenda_investment_response.dart";
import "../models/investment/get_otp_for_investment_request.dart";
import "../models/investment/get_single_investment_response.dart";
import "../models/investment/redeem_investment_request.dart";
import "../models/investment/topup_investment_request.dart";
import "../models/investment/create_investment_response.dart";
import "../models/loan/apply_for_loan_request.dart";
import "../models/loan/apply_for_loan_response.dart";
import "../models/loan/create_guarantor_request.dart";
import "../models/loan/get_loan_balance_response.dart";
import "../models/loan/get_loan_by_id_response.dart";
import "../models/loan/get_loan_details_response.dart";
import "../models/loan/get_loan_statistics_response.dart";
import "../models/loan/get_loan_summary_response.dart";
import "../models/loan/guarantor_model.dart";
import "../models/loan/loan_record_model.dart";
import "../models/notification/get_all_paginated_notifications_response.dart";
import "../models/notification/get_notification_by_id_response.dart";
import "../models/notification/mark_all_as_read_response.dart";
import "../models/notification/mark_notification_as_read_response.dart";
import "../models/notification/save_user_token_response.dart";
import "../models/profile/add_bank_details_request.dart";
import "../models/profile/add_documents_request.dart";
import "../models/profile/create_next_of_kin_request.dart";
import "../models/profile/create_profile_request.dart";
import "../models/profile/get_beneficiaries_response.dart";
import "../models/profile/get_profile_response.dart";
import "../models/profile/update_profile_request.dart";
import "../models/profile/upload_single_doc_response.dart";
import "../models/send_otp/send_otp_request.dart";
import "../models/send_otp/send_otp_response.dart";
import "../models/transaction_pin/check_pin_response.dart";
import "../models/transaction_pin/create_pin_request.dart";
import "../models/transaction_pin/create_pin_response.dart";
import "../models/transaction_pin/reset_pin_request.dart";
import "../models/transfer/get_alltransactions_response.dart";
import "../models/transfer/get_beneficiary_account_response.dart";
import "../models/transfer/get_sender_account_response.dart";
import "../models/transfer/get_transfer_transaction_history_response.dart";
import "../models/transfer/transfer_request.dart";
import "../models/transfer/transfer_response.dart";
import "../models/update_firebase_phone/update_firebase_phone_request.dart";
import "../models/update_firebase_phone/update_firebase_phone_response.dart";
import "../models/verify_otp/verify_otp_request.dart";
import "../models/verify_otp/verify_otp_response.dart";
import "../models/wallet/get_dashbord_balance_response.dart";
import "../models/wallet/get_wallet_balance_response.dart";
import "../models/wallet/get_wallet_response.dart";

part "api_definition.g.dart";

@RestApi(baseUrl: AppPrefs.baseUrl)
abstract class ApiDefinition {
  factory ApiDefinition(Dio dio) = _ApiDefinition;

  static const _authorization = "Authorization";

  @POST("/users/update-firebase-phone")
  Future<UpdateFirebasePhoneRespnse> updateFirebasePhone(
    @Header(_authorization) String token,
    @Body() UpdateFirebasePhoneRequest body,
  );

  @POST("/users/send-otp")
  Future<SendOtpResponse> sendOtp(
    @Header(_authorization) String token,
    @Body() SendOtpRequest body,
  );

  @POST("/users/verify-otp")
  Future<VerifyOtpResponse> verifyOtp(
    @Header(_authorization) String token,
    @Body() VerifyOtpRequest body,
  );

  @POST("/users/validate-bvn")
  Future<BvnResponse> validateBvn(
    @Header(_authorization) String token,
    @Body() BvnRequest body,
  );

  @POST("/users/create-profile-web")
  Future<void> createProfile(
    @Header(_authorization) String token,
    @Body() CreateProfileRequest body,
  );

  @GET("/users/get-profile")
  Future<GetProfileResponse> getProfile(
    @Header(_authorization) String token,
  );

  // TODO(Mitchel): this is the same as get profile
  @GET("/users/get-profile")
  Future<GetBusinessProfileResponse> getBusinessProfile(
    @Header(_authorization) String token,
  );

  @PUT("/users/update")
  Future<void> updateProfile(
    @Header(_authorization) String token,
    @Body() UpdateProfileRequest body,
  );

  @POST("/loan-details/create/next-of-kin")
  Future<void> createNextOfKin(
    @Header(_authorization) String token,
    @Body() CreateNextOfKinRequest body,
  );

  @DELETE("/users/delete/{id}")
  Future<void> deleteProfile(
    @Header(_authorization) String token,
    @Path("id") String id,
  );

  @POST("/users/user-limit-increase-request")
  Future<IncreaseUserTransactionLimitResponse> increaseUserTransactionLimit(
    @Header(_authorization) String token,
    @Body() IncreaseUserTransactionLimitRequest body,
  );

  @GET("/users/dashboard-balances")
  Future<GetDashboardBalancesResponse> getDashboardBalances(
    @Header(_authorization) String token,
  );

  @POST("/transaction-pin/create-pin")
  Future<CreatePinResponse> createTransactionPin(
    @Header(_authorization) String token,
    @Body() CreatePinRequest body,
  );

  @GET("/beneficiary/get-all-beneficiaries")
  Future<List<GetAllUserBeneficiaryResponse>> getAllBeneficiaries(
    @Header("Authorization") String token,
    @Query("type") String type,
  );

  @GET("/beneficiary/get-a-beneficiary/{accountNumber}")
  Future<GetAllUserBeneficiaryResponse> getSingleBeneficiary(
    @Header("Authorization") String token,
    @Path("accountNumber") String accountNumber,
  );

  @POST("/transaction-pin/reset-pin")
  Future<CreatePinResponse> changeTransactionPin(
    @Header(_authorization) String token,
    @Body() ChangePinRequest body,
  );

  @GET("/transaction-pin/check-pin")
  Future<CheckPinResponse> checkTransactionPin(
    @Header(_authorization) String token,
  );

  @GET("/transaction-pin/factory-reset-pin")
  Future<CreatePinResponse> resetTransactionPin(
    @Header(_authorization) String token,
  );

  @POST("/loan-details/create/organization")
  Future<void> createBusinessProfile(
    @Header(_authorization) String token,
    @Body() CreateBusinessProfileRequest body,
  );

  // this is the same as get wallet,
  @GET("/loan-wallet/get-wallet")
  Future<void> createWallet(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @GET("/loan-wallet/get-wallet")
  Future<GetWalletResponse> getWallet(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @GET("/loan-wallet/vfd-wallet-balance/{accountNumber}")
  Future<GetWalletBalanceResponse> getWalletBalance(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Path("accountNumber") String accountNumber,
  );

  @GET("/vfd-nip/banks")
  Future<GetBanksResponse> getBanks();

  @GET("/vfd-nip/user-account-enquiry")
  Future<GetSenderAccountResponse> getSenderAccount(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Query("accountNumber") String accountNumber,
  );

  @GET("/vfd-nip/beneficiary-account-enquiry")
  Future<GetBeneficiaryAccountResponse> getBeneficiaryAccount(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Query("accountnumber") String accountNumber,
    @Query("bankcode") String bankcode,
    @Query("transfer_type") String transferType,
  );

  @POST("/vfd-nip/transfer")
  Future<TransferResponse> transfer(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Body() TransferRequest body,
  );

  @GET("/users/dashboard-balances")
  Future<GetLoanBalanceResponse> getLoanBalance(
    @Header(_authorization) String token,
  );

  @GET("/loan-details/loan-details")
  Future<GetLoanDetailsResponse?> getLoanDetails(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @POST("/loan-details/create/bank-details")
  Future<void> addBankDetails(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Body() AddBankDetailsRequest body,
  );

  @POST("/loan-details/upload/{type}")
  Future<UploadSingleDocResponse> uploadJpegDocument(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck, {
    @Path("type") required String docType,
    @Part(name: "file", contentType: "image/jpeg") required File file,
  });

  @POST("/loan-details/upload/{type}")
  Future<UploadSingleDocResponse> uploadJpgDocument(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck, {
    @Path("type") required String docType,
    @Part(name: "file", contentType: "image/jpg") required File file,
  });

  @POST("/loan-details/upload/{type}")
  Future<UploadSingleDocResponse> uploadPngDocument(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck, {
    @Path("type") required String docType,
    @Part(name: "file", contentType: "image/png") required File file,
  });

  @POST("/loan-details/upload/{type}")
  Future<UploadSingleDocResponse> uploadPdfDocument(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck, {
    @Path("type") required String docType,
    @Part(name: "file", contentType: "application/pdf") required File file,
  });

  @POST("/loan-details/save-documents")
  Future<void> saveDocuments(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Body() AddDocumentsRequest body,
  );

  // @MultiPart()
  // @POST("/loan-details/upload/{livenessImage}")
  // Future<UploadSingleDocResponse> uploadLivenessDocument(
  //   @Header(_authorization) String token,
  //   @Header("cf-cache-status-check") String cfCacheStatusCheck, {
  //   @Path("livenessImage") required String docType,
  //   @Part(name: "file", contentType: "image/jpeg") required File file,
  // });

  @MultiPart()
  @POST("/loan-details/upload/{documentName}")
  Future<UploadSingleDocResponse> uploadLivenessDocument(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck, {
    @Path("documentName") required String documentName,
    @Part(name: "file", contentType: "image/jpeg") required File file,
    @Part(name: "path") required String path,
  });

  @GET("/sureties")
  Future<List<GuarantorModel>> getGuarantors(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @POST("/sureties/create")
  Future<void> createGuarantors(
    @Header(_authorization) String token,
    @Body() CreateGuarantorRequest body,
  );

  @GET("/loans/loan-statistics")
  Future<GetLoanStatisticsResponse> getLoanStatistics(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @GET("/loans/get-loans")
  Future<List<LoanRecordModel>> getLoans(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @GET("/loans/get-loan/{id}")
  Future<GetLoanByIdResponse?> getLoanById(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Path("id") String id,
  );

  // TODO(Mitchel): Remember to call this endpoint
  @GET("/loans/accept-offer/{id}")
  Future<void> acceptLoanOffer(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Path("id") String id,
  );

  @GET("/loan-wallet/paginated-all-transactions")
  Future<GetTransferTransactionHistoryResponse> getTransferTransactionHistory(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Query("page") int? page,
    @Query("limit") int? limit,
  );

  @GET("/loan-wallet/all-transactions")
  Future<GetAllTransactionsResponse> getAllTransactionHistory(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @GET("/lenda-investment/single-lenda-investment")
  Future<GetSingleInvestmentResponse> getSingleInvestment(
    @Header("Authorization") String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Query("id") String id,
  );

  @POST("/loans/create-loan-web")
  Future<ApplyForLoanResponse?> applyForLoan(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Body() ApplyForLoanRequest body,
  );

  @GET("/loans/details-web")
  Future<GetLoanSummaryResponse> getLoanSummary(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Query("amount") String amount,
    @Query("tenor") String tenor,
    @Query("type") String type,
  );

  @GET("/lenda-investment/All-lenda-investments")
  Future<List<GetAllLendaInvestmentsPerUserResponse>>
      getAllLendaInvestmentPerUser(
    @Header(_authorization) String token,
  );

  @GET("/lenda-investment/lenda-investment-plans")
  Future<List<GetAllLendaInvestmentsPlanResponse>> getAllLendaInvestmentPlans(
    @Header(_authorization) String token,
  );

  @GET("/investment/active-investments")
  Future<GetActiveInvestmentResponse> getUsersActiveInvestment(
    @Header(_authorization) String token,
  );

  @POST("/lenda-investment/create-user-lenda-investment")
  Future<CreateInvestmentResponse> createLendaInvestment(
    @Header(_authorization) String token,
    @Body() CreateLendaInvestmentRequest body,
  );

  @POST("/normiworld-bill-payment/get-airtime-provider")
  Future<AirtimeProviderResponse> fetchAirtimeProviders(
    @Header(_authorization) String token,
    @Body() AirtimeProviderRequest body,
  );

  @POST("/normiworld-bill-payment/get-provider-products")
  Future<GetAllBillProviderResponse> fetchAllProductProvider(
    @Header(_authorization) String token,
    @Body() ProviderProductRequest body,
  );

  @POST("/normiworld-bill-payment/get-data-provider")
  Future<MobileDataProviderResponse> fetchMobileDataProvider(
    @Header(_authorization) String token,
    @Body() MobileDataProviderRequest body,
  );

  @POST("/normiworld-bill-payment/get-electricity-provider")
  Future<ElectricityProviderResponse> fetchElectricityProviders(
    @Header(_authorization) String token,
    @Body() ElectricityProviderRequest body,
  );

  @POST("/normiworld-bill-payment/get-tv-cables")
  Future<CableTvProviderResponse> fetchCableTvProviders(
    @Header(_authorization) String token,
    @Body() CableTvProviderRequest body,
  );

  @POST("/normiworld-bill-payment/purchase-airtime")
  Future<ApiResponse> purchaseAirtimeProvider(
    @Header(_authorization) String token,
    @Body() PurchaseAnyProviderRequest body,
  );

  @POST("/normiworld-bill-payment/purchase-data")
  Future<ApiResponse> purchaseMobileData(
    @Header(_authorization) String token,
    @Body() PurchaseAnyProviderRequest body,
  );

  @POST("/normiworld-bill-payment/purchase-tv-bouquets")
  Future<ApiResponse> purchaseCableTvProvider(
    @Header(_authorization) String token,
    @Body() PurchaseAnyProviderRequest body,
  );

  @GET("/normiworld-bill-payment/electricity-token/{transactionRef}")
  Future<ApiResponse> getUtilityToken(
    @Header(_authorization) String token,
    @Path("transactionRef") String transactionRef,
  );

  @POST("/normiworld-bill-payment/purchase-power")
  Future<ApiResponse> purchaseElectricityProvider(
    @Header(_authorization) String token,
    @Body() PurchaseAnyProviderRequest body,
  );

  @POST("/normiworld-bill-payment/lookup-account")
  Future<ValidateMeterNumberResponse> validateMeterNumber(
    @Header(_authorization) String token,
    @Body() ValidateMeterNumberRequest body,
  );

  @GET("/loan-wallet/generate-transaction-statement")
  Future<GenerateEstatementResponse> generateEstatement(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Query("startDate") String startDate,
    @Query("endDate") String endDate,
  );

  @POST('/lenda-investment/topUp-lenda-investment')
  Future<ApiResponse> topUpLendaInvestment(
    @Header(_authorization) String token,
    @Body() TopupLendaInvestmentRequest body,
  );

  @POST('/lenda-investment/initiate-redemption-to-get-otp')
  Future<ApiResponse> getLendaOTP(
    @Header(_authorization) String token,
    @Body() GetOtpLendaInvestmentRequest body,
  );

  @POST('/lenda-investment/complete-redemption')
  Future<ApiResponse> redeemLendaInvestment(
    @Header(_authorization) String token,
    @Body() RedeemLendaInvestmentRequest body,
  );

  @GET("/notifications")
  Future<GetAllNotificationsResponse> getNotifications(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Query("page") int? page,
    @Query("limit") int? limit,
    @Query("sort") String? sort,
  );

  @GET("/notifications/{id}")
  Future<GetNotificationByIdResponse> getNotificationById(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Path("id") String id,
  );

  @PATCH("/notifications/{id}/mark-read")
  Future<MarkNotificationAsReadResponse> markNotificationAsRead(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Path("id") String id,
  );

  @PATCH("/notifications/mark-read")
  Future<MarkAllAsReadResponse> markAllNotificationsAsRead(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @PATCH("/users/me/fcm-token")
  Future<SaveUserTokenResponse> saveFcmToken(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
    @Body() Map<String, String> body,
  );

  @DELETE("/users/me/fcm-token/{token}")
  Future<void> deleteFcmToken(
    @Header(_authorization) String token,
    @Path("token") String fcmToken,
  );
}
