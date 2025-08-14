import "package:dio/dio.dart";

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Only wrap if we actually have a server response
    if (err.type == DioExceptionType.badResponse &&
        err.response?.data == null) {
      err = err.copyWith(
        response: Response(
          requestOptions: err.requestOptions,
          data: {
            "message": "An unexpected error occurred",
            "errors": {},
            "status": "BAD_REQUEST",
            "timestamp": DateTime.now().toIso8601String(),
          },
        ),
      );
    }

    super.onError(err, handler);
  }
}
