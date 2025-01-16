import "package:dio/dio.dart";
import "package:retrofit/retrofit.dart";

import "../../../configs/prefs/app_prefs.dart";
import "../models/business_profile/create_business_profile_request.dart";
import "../models/business_profile/get_business_profile_response.dart";
import "../models/bvn/bvn_request.dart";
import "../models/bvn/bvn_response.dart";
import "../models/get_dashbord_balance_response.dart";
import "../models/get_wallet_response.dart";
import "../models/increase_user_limit/increase_user_transaction_limit_request.dart";
import "../models/profile/create_profile_request.dart";
import "../models/profile/get_profile_response.dart";
import "../models/send_otp/send_otp_request.dart";
import "../models/send_otp/send_otp_response.dart";
import "../models/transaction_pin/check_pin_response.dart";
import "../models/transaction_pin/create_pin_request.dart";
import "../models/transaction_pin/create_pin_response.dart";
import "../models/update_firebase_phone/update_firebase_phone_request.dart";
import "../models/update_firebase_phone/update_firebase_phone_response.dart";
import "../models/verify_otp/verify_otp_request.dart";
import "../models/verify_otp/verify_otp_response.dart";

part "api_definition.g.dart";

@RestApi(baseUrl: AppPrefs.baseUrl)
abstract class ApiDefinition {
  factory ApiDefinition(Dio dio) = _ApiDefinition;

  static const _authorization = "Authorization";

  @POST("/api/v1/users/update-firebase-phone")
  Future<UpdateFirebasePhoneRespnse> updateFirebasePhone(
    @Header(_authorization) String token,
    @Body() UpdateFirebasePhoneRequest body,
  );

  @POST("/api/v1/users/send-otp")
  Future<SendOtpResponse> sendOtp(
    @Header(_authorization) String token,
    @Body() SendOtpRequest body,
  );

  @POST("/api/v1/users/verify-otp")
  Future<VerifyOtpResponse> verifyOtp(
    @Header(_authorization) String token,
    @Body() VerifyOtpRequest body,
  );

  @POST("/api/v1/users/validate-bvn")
  Future<BvnResponse> validateBvn(
    @Header(_authorization) String token,
    @Body() BvnRequest body,
  );

  @POST("/api/v1/users/create-profile-web")
  Future<void> createProfile(
    @Header(_authorization) String token,
    @Body() CreateProfileRequest body,
  );

  @GET("/api/v1/users/get-profile")
  Future<GetProfileResponse> getProfile(
    @Header(_authorization) String token,
  );

  @GET("/api/v1/users/get-profile")
  Future<GetBusinessProfileResponse> getBusinessProfile(
    @Header(_authorization) String token,
  );

  @PUT("/api/v1/users/update")
  Future<void> updateProfile(
    @Header(_authorization) String token,
    @Body() CreateProfileRequest body,
  );

  @DELETE("/api/v1/users/delete/{id}")
  Future<void> deleteProfile(
    @Header(_authorization) String token,
    @Path("id") String id,
  );

  @POST("/api/v1/users/user-limit-increase-request")
  Future<void> increaseUserTransactionLimit(
    @Header(_authorization) String token,
    @Body() IncreaseUserTransactionLimitRequest body,
  );

  @GET("/api/v1/users/dashboard-balances")
  Future<GetDashboardBalancesResponse> getDashboardBalances(
    @Header(_authorization) String token,
  );

  @POST("/api/v1/transaction-pin/create-pin")
  Future<CreatePinResponse> createTransactionPin(
    @Header(_authorization) String token,
    @Body() CreatePinRequest body,
  );

  @GET("/api/v1/transaction-pin/check-pin")
  Future<CheckPinResponse> checkTransactionPin(
    @Header(_authorization) String token,
  );

  @POST("/api/v1/loan-details/create/organization")
  Future<void> createBusinessProfile(
    @Header(_authorization) String token,
    @Body() CreateBusinessProfileRequest body,
  );

  @GET("/api/v1/loan-wallet/get-wallet")
  Future<void> createWallet(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );

  @GET("/api/v1/loan-wallet/get-wallet")
  Future<GetWalletResponse> getWallet(
    @Header(_authorization) String token,
    @Header("cf-cache-status-check") String cfCacheStatusCheck,
  );
}
