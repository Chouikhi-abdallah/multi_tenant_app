import 'package:dio/dio.dart';
import '../config/flavor_config.dart';
import 'logging_interceptor.dart';

class DioClient {
  late final Dio dio;

  DioClient(FlavorConfig config, {List<Interceptor>? customInterceptors}) {
    dio = Dio(
      BaseOptions(
        baseUrl: config.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    dio.interceptors.add(LoggingInterceptor());

    if (customInterceptors != null) {
      dio.interceptors.addAll(customInterceptors);
    }
  }
}
