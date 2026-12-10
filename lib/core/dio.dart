import 'dart:developer';

import 'package:dio/dio.dart';

class DioService {
  final String baseUrl;

  DioService(this.baseUrl);

  Dio setup() {
    final dio = Dio(BaseOptions(baseUrl: baseUrl));

    // Interceptors
    dio.interceptors.add(LogInterceptor());
    // if we had auth we would have created an AuthInterceptor

    return dio;
  }
}

class LogInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    log("➡️ ${options.method} ${options.path}");
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    log("✅ ${response.statusCode} ${response.requestOptions.path}");
    handler.next(response);
  }
}
