// ignore_for_file: avoid_dynamic_calls

import "dart:developer";

import "package:dio/dio.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../reuseable/utils/exceptions/trade_lenda_exception.dart";
import "../firebase/firebase_service.dart";
import "definition/api_definition.dart";
import "dio/dio_provider.dart";
import "models/bvn/bvn_request.dart";
import "models/bvn/bvn_response.dart";
import "models/create_profile/create_profile_request.dart";
import "models/error_model.dart";
import "models/send_otp/send_otp_request.dart";
import "models/update_firebase_phone/update_firebase_phone_request.dart";
import "models/update_firebase_phone/update_firebase_phone_response.dart";
import "models/verify_otp/verify_otp_request.dart";
import "models/verify_otp/verify_otp_response.dart";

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

  Future<T> _guard<T>(Future<T> Function() future) async {
    try {
      return await future();
    } on DioException catch (error, stackTrace) {
      var res = error.response?.data;
      log(res.toString());
      log(error.toString(), stackTrace: stackTrace);
      if (res is String) {
        var d = ErrorModel.fromRawJson(res);
        log(d.toString());
        throw TradeLendaException(d.message);
        // throw Exception(res);
      } else {
        throw TradeLendaException(res["message"]);
      }
    } catch (error, stackTrace) {
      log(error.toString(), stackTrace: stackTrace);
      throw TradeLendaException("An Unexpected Error Occured");
    }
  }

  Future<UpdateFirebasePhoneRespnse> updateFirebasePhone(
    String phoneNumber,
    String uuid,
  ) async {
    return _guard<UpdateFirebasePhoneRespnse>(() async {
      var response = await _apiDefinition.updateFirebasePhone(
        await _token,
        UpdateFirebasePhoneRequest(phoneNumber: phoneNumber, uuid: uuid),
      );
      return response;
    });
  }

  Future<void> sendOtp({
    required String email,
    required String firstName,
    required String phoneNumber,
    required String uuid,
  }) async {
    return _guard<void>(() async {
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
    });
  }

  Future<VerifyOtpResponse> verifyOtp({
    required String otpCode,
    required String uuid,
  }) async {
    return _guard<VerifyOtpResponse>(() async {
      var response = await _apiDefinition.verifyOtp(
        await _token,
        VerifyOtpRequest(
          otpCode: otpCode,
          uuid: uuid,
        ),
      );
      return response;
    });
  }

  Future<BvnResponse> validateBvn(String bvn) async {
    return _guard<BvnResponse>(() async {
      var response = await _apiDefinition.validateBvn(
        await _token,
        BvnRequest(bvn: bvn),
      );
      return response;
    });
  }

  // TODO(Mitchel): temporarily returning void for create profile
  Future<void> createProfile(CreateProfileRequest profile) async {
    return _guard<void>(() async {
      var response = await _apiDefinition.createProfile(
        await _token,
        profile,
      );
      return response;
    });
  }
}
