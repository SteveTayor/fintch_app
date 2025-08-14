import "package:dio/dio.dart";

class ConnectivityInterceptor extends Interceptor {
  final bool Function() isOffline;

  ConnectivityInterceptor(this.isOffline);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (isOffline()) {
      handler.reject(
        DioException(
          requestOptions: options,
          type: DioExceptionType.unknown,
          error: "No internet connection",
        ),
      );
      return;
    }
    super.onRequest(options, handler);
  }
}
