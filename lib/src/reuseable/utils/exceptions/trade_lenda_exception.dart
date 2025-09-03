import "dart:developer";

import "package:dio/dio.dart";
import "package:firebase_auth/firebase_auth.dart";
import "package:flutter/material.dart";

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
      message =
          "We cannot process your request right now. Please try again later.";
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
    "email-already-in-use" ||
    "auth/email-already-in-use" =>
      "The email you provided is already in use. Try logging in or use a different email.",
    "wrong-password" ||
    "invalid-credential" ||
    "auth/wrong-password" ||
    "auth/invalid-credential" =>
      "Either your email or password is incorrect. Please verify and try again, or reset your password.",
    "invalid-email" ||
    "auth/invalid-email" =>
      "The email address looks invalid. Please check and try again.",
    "user-not-found" ||
    "auth/user-not-found" =>
      "No account found for the given email. Please sign up first.",
    "user-disabled" ||
    "auth/user-disabled" =>
      "Your account has been disabled. Please contact support.",
    "too-many-requests" ||
    "auth/too-many-requests" =>
      "Too many attempts. Please wait a moment and try again.",
    "network-request-failed" ||
    "auth/network-request-failed" =>
      "Network error. Please check your internet connection and try again.",

    // Account creation / sign-in flows
    "operation-not-allowed" ||
    "auth/operation-not-allowed" =>
      "This sign-in method is not enabled. Please contact support.",
    "weak-password" ||
    "auth/weak-password" =>
      "The password is too weak. Please choose a stronger password.",

    // Credential/linking errors
    "credential-already-in-use" ||
    "auth/credential-already-in-use" =>
      "This credential is already linked to another account.",
    "account-exists-with-different-credential" ||
    "auth/account-exists-with-different-credential" =>
      "An account already exists with the same email but different sign-in credentials. Try another sign-in method.",
    "provider-already-linked" ||
    "auth/provider-already-linked" =>
      "This provider is already linked to your account.",
    "no-such-provider" ||
    "auth/no-such-provider" =>
      "The requested authentication provider is not available.",

    // Action code (email verification / password reset) errors
    "invalid-action-code" ||
    "auth/invalid-action-code" =>
      "This verification link or code is invalid. Request a new one and try again.",
    "expired-action-code" ||
    "auth/expired-action-code" =>
      "This verification link or code has expired. Please request a new one.",

    // Phone / SMS verification errors
    "invalid-verification-code" ||
    "auth/invalid-verification-code" =>
      "The SMS verification code is invalid. Please re-enter the code or request a new one.",
    "invalid-verification-id" ||
    "auth/invalid-verification-id" =>
      "Verification failed. Please try again or request a new code.",
    "quota-exceeded" ||
    "auth/quota-exceeded" =>
      "SMS quota exceeded. Please try again later.",

    // Token / session errors
    "invalid-user-token" ||
    "auth/invalid-user-token" =>
      "Your session is invalid. Please sign in again.",
    "user-token-expired" ||
    "auth/user-token-expired" ||
    "id-token-expired" ||
    "auth/id-token-expired" =>
      "Your session has expired. Please sign in again.",
    "requires-recent-login" ||
    "auth/requires-recent-login" =>
      "This action is sensitive and requires recent authentication. Please sign in again and try.",

    // Action/linking config issues (rare, but helpful to map)
    "missing-android-pkg-name" ||
    "auth/missing-android-pkg-name" =>
      "Missing configuration for Android. Contact support.",
    "missing-continue-uri" ||
    "auth/missing-continue-uri" =>
      "Missing continue URL for this operation. Contact support.",
    "unauthorized-continue-uri" ||
    "auth/unauthorized-continue-uri" =>
      "This continue URL is not authorized. Contact support.",

    // Other common / fallback codes
    "popup-closed-by-user" ||
    "auth/popup-closed-by-user" =>
      "Sign-in popup closed. Please try again.",
    "cancelled-popup-request" ||
    "auth/cancelled-popup-request" =>
      "Sign-in was cancelled. Please try again.",

    // Default actionable fallback
    _ => "Authentication failed. Please verify your credentials or try again",
  };
}

// Dio HTTP status code messages
String dioErrorCodes(int statusCode) {
  return switch (statusCode) {
    400 =>
      "Bad request. Please check the information you entered and try again.",
    401 => "Session expired or unauthorized. Please sign in again.",
    // 402 => "Payment required. Please check your payment details and try again.",
    403 => "You don’t have permission to perform this action.",
    404 => "Requested resource not found. Please check and try again.",
    405 => "Method not allowed. Please try again.",
    408 => "Request timed out. Please check your connection and retry.",
    409 => "Conflict occurred. The action could not be completed as requested.",
    410 => "The requested resource is no longer available.",
    422 => "Validation failed. Please review the input and correct any errors.",
    423 => "Resource is currently locked. Please try again later.",
    429 => "Too many requests. Please wait a moment and try again.",
    500 => "Server error. Please try again shortly.",
    502 =>
      "Bad gateway communicating with our servers. Please try again later.",
    503 =>
      "Service temporarily unavailable. Please try again in a few minutes.",
    504 => "Server timeout. Please try again.",
    _ =>
      "We cannot process your current request right now. Please try again later."
  };
}
