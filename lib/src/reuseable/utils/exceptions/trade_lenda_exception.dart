import "dart:developer";

import "package:firebase_auth/firebase_auth.dart";

import "error_codes.dart";

class TradeLendaException implements Exception {
  final String message;

  TradeLendaException(this.message) {
    log(message, stackTrace: StackTrace.current);
  }

  factory TradeLendaException.fromFirebaseAuth(
    FirebaseAuthException exception,
  ) {
    log("code: ${exception.code}");
    var message = errorCodes(exception.code);
    return TradeLendaException(message);
  }

  @override
  String toString() {
    return message;
  }
}
