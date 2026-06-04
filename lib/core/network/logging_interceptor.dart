import 'package:dio/dio.dart';
import 'package:logger/logger.dart';

class LoggingInterceptor extends Interceptor {
  final Logger logger = Logger();

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    logger.i('=> ${options.method} ${options.uri}');
    logger.d('Headers: ${options.headers}');
    if (options.data != null) logger.d('Data: ${options.data}');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.i('<= ${response.statusCode} ${response.requestOptions.uri}');
    logger.d('Response Data: ${response.data}');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    logger.e('<= Error ${err.response?.statusCode} ${err.requestOptions.uri}');
    logger.e('Message: ${err.message}');
    if (err.response?.data != null) logger.e('Error Data: ${err.response?.data}');
    super.onError(err, handler);
  }
}
