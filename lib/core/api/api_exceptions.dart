import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;

  ApiException(this.message);
  factory ApiException.fromDioException(DioException dioException) {
    switch (dioException.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException('انتهت مهلة الاتصال بالخادم ⏱️');
      case DioExceptionType.badResponse:
        return ApiException(
          _handleStatusCode(dioException.response?.statusCode),
        );
      case DioExceptionType.connectionError:
        return ApiException('لا يوجد اتصال بالإنترنت 📶');
      default:
        return ApiException('حدث خطأ غير متوقع، حاول لاحقاً ⚠️');
    }
  }
  static String _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'طلب غير صحيح 🚫';
      case 401:
      case 403:
        return 'غير مصرح بالوصول 🔒';
      case 404:
        return 'العنصر غير موجود 🔍';
      case 500:
        return 'خطأ في الخادم 💥';
      default:
        return 'خطأ رقم: $statusCode ⚠️';
    }
  }

  @override
  String toString() => message;
}
