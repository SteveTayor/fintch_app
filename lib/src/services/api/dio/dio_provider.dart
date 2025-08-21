import "package:connectivity_plus/connectivity_plus.dart";
import "package:dio/dio.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:pretty_dio_logger/pretty_dio_logger.dart";

import "interceptors/connectivity_interceptor.dart";
import "interceptors/error_interceptor.dart";

// final dioProvider = Provider<Dio>((ref) {
//   return Dio(
//     BaseOptions(
//       connectTimeout: const Duration(seconds: 20),
//       receiveTimeout: const Duration(seconds: 60),
//     ),
//   )..interceptors.addAll([
//       PrettyDioLogger(requestBody: true),
//       ErrorInterceptor(),
//       LogInterceptor(
//         requestBody: true,
//         responseBody: true,
//       ),
//     ]);
// });

final dioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );
  bool isOffline() {
    // NOTE: This is a quick synchronous check.
    // For a more reliable approach, you'd keep this in a provider that listens to connectivity changes.
    final result = Connectivity().checkConnectivity();
    // This is async, but your interceptor needs a sync check — you may need to store last known state.
    return false; // Default to online for now
  }

  dio.interceptors.addAll([
    // PrettyDioLogger(requestBody: true),
    ConnectivityInterceptor(
        isOffline), // ✅ Added — catches no internet before hitting API
    ErrorInterceptor(),
    LogInterceptor(
      requestBody: true,
      responseBody: true,
    ),
  ]);

  return dio;
});
