import 'package:dio/dio.dart';
import 'package:kutuku_e_commera/core/api/api_exceptions.dart';

class DioClient {
  late Dio _dio;
  DioClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: 'https://fakestoreapi.com/',
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {'content-type': 'application/json'},
      ),
    );
    // إضافة Interceptor لطباعة الطلبات أثناء التطوير
    _dio.interceptors.add(
      LogInterceptor(requestBody: true, responseBody: true),
    );
  }
  // دالة لجلب البيانات
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response;
    } on DioException catch (e) {
      throw ApiException.fromDioException(e);
    }
  }
}
