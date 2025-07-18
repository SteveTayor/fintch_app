import "package:dio/dio.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";
import "package:pretty_dio_logger/pretty_dio_logger.dart";

import "interceptors/error_interceptor.dart";

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 60),
    ),
  )..interceptors.addAll([
      PrettyDioLogger(requestBody: true),
      ErrorInterceptor(),
      LogInterceptor(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
      ),
    ]);
});
