import "package:dio/dio.dart";

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    var response = Response(
      requestOptions: err.requestOptions,
      data: err.response?.data ??
          {
            "message": "An unexpected error occurred",
            "errors": {},
            "status": "BAD_REQUEST",
            "timestamp": "2024-11-29T08:56:42.505179Z",
          },
    );
    err = err.copyWith(response: response);

    super.onError(err, handler);
  }
}
