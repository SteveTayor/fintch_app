import "dart:developer";

// import "package:firebase_auth/firebase_auth.dart";

// import "error_codes.dart";

// class TradeLendaException implements Exception {
//   final String message;

//   TradeLendaException(this.message) {
//     log(message, stackTrace: StackTrace.current);
//   }

//   factory TradeLendaException.fromFirebaseAuth(
//     FirebaseAuthException exception,
//   ) {
//     log("code: ${exception.code}");
//     var message = errorCodes(exception.code);
//     return TradeLendaException(message);
//   }

//   @override
//   String toString() {
//     return message;
//   }
// }
import "dart:developer";
import "package:firebase_auth/firebase_auth.dart";
import "package:dio/dio.dart";
import "package:flutter/material.dart";

import "error_codes.dart";

class TradeLendaException implements Exception {
  final String message;

  TradeLendaException(this.message) {
    log(message, stackTrace: StackTrace.current);
  }

  /// FirebaseAuthException handler
  factory TradeLendaException.fromFirebaseAuth(
    FirebaseAuthException exception,
  ) {
    log("FirebaseAuthException code: ${exception.code}");
    debugPrint("FirebaseAuthException code: ${exception.code}");
    var message = firebaseErrorCodes(exception.code);
    return TradeLendaException(message);
  }

  /// DioException handler
  factory TradeLendaException.fromDio(DioException exception) {
    String message;

    if (exception.type == DioExceptionType.connectionTimeout) {
      message = "Connection timed out. Please check your internet connection.";
    } else if (exception.type == DioExceptionType.receiveTimeout) {
      message = "Server took too long to respond. Please try again.";
    } else if (exception.type == DioExceptionType.badResponse) {
      final statusCode = exception.response?.statusCode ?? 0;
      message = dioErrorCodes(statusCode);
    } else if (exception.type == DioExceptionType.unknown) {
      message = "Unable to connect. Please check your network and try again.";
    } else {
      message = "An unexpected network error occurred.";
    }

    log("DioException type: ${exception.type}, statusCode: ${exception.response?.statusCode}");
    return TradeLendaException(message);
  }

  @override
  String toString() => message;
}

// ---------- ERROR CODE MAPPINGS ----------

// Firebase Auth error messages
String firebaseErrorCodes(String code) {
  return switch (code) {
    "email-already-in-use" =>
      "The email you provided is already in use by another Trader",
    "wrong-password" ||
    "invalid-credential" =>
      "Either your email or password is incorrect.\nPlease verify and try again",
    "phone-number-already-exists" =>
      "The phone number you provided is already in use by another Trader",
    "invalid-email" =>
      "The email address you entered is invalid. Please check and try again.",
    "user-not-found" =>
      "No account found for the given email. Please sign up first.",
    "user-disabled" =>
      "Your account has been disabled. Please contact support.",
    "too-many-requests" =>
      "Too many login attempts. Please wait a moment and try again.",
    "network-request-failed" =>
      "Network error. Please check your internet connection.",
    _ => "Something unexpected happened...\nPlease try again",
  };
}

// Dio HTTP status code messages
String dioErrorCodes(int statusCode) {
  return switch (statusCode) {
    400 => "Bad request. Please check the information you entered.",
    401 => "Unauthorized. Please log in again.",
    403 => "You do not have permission to perform this action.",
    404 => "The requested resource could not be found.",
    408 => "Request timed out. Please try again.",
    409 => "A conflict occurred. Please try again.",
    422 => "Validation failed. Please check your input.",
    500 => "Server error. Please try again later.",
    502 => "Bad gateway. Please try again later.",
    503 => "Service is currently unavailable. Please try again later.",
    504 => "Server timeout. Please try again.",
    _ => "An unexpected server error occurred. Please try again.",
  };
}
