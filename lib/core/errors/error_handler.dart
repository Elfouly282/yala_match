import 'package:dio/dio.dart';
import 'failure.dart';
import '../api/api_constant.dart';

class ErrorHandler {
  static Failure handle(dynamic error) {
    if (error is DioException) {
      return _handleDioError(error);
    }
    if (error is Failure) {
      return error;
    }
    return ServiceFailure(message: error.toString());
  }

  static Failure _handleDioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.sendTimeout:
        return ServiceFailure(message: 'انتهت مهلة الاتصال، حاول مجدداً');
      case DioExceptionType.connectionError:
        return NoInternetFailure(message: 'لا يوجد اتصال بالإنترنت');
      case DioExceptionType.badResponse:
        return _handleStatusCode(error);
      case DioExceptionType.cancel:
        return ServiceFailure(message: 'تم إلغاء الطلب');
      default:
        return ServiceFailure(message: 'حدث خطأ غير متوقع');
    }
  }

  static Failure _handleStatusCode(DioException error) {
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    String message = _extractMessage(responseData);

    switch (statusCode) {
      case 400:
        return ApiFailure(message: message.isEmpty ? 'طلب غير صالح' : message);
      case 401:
        return AuthenticationException(
          message.isEmpty ? 'غير مصرح، يرجى تسجيل الدخول' : message,
        );
      case 403:
        return ApiFailure(message: message.isEmpty ? 'غير مسموح' : message);
      case 404:
        return ApiFailure(message: message.isEmpty ? 'لم يتم العثور على البيانات' : message);
      case 422:
        return ValidationException(
          message.isEmpty ? 'بيانات غير صالحة' : message,
        );
      case 500:
        return ServerException(
          message.isEmpty ? 'خطأ في الخادم، حاول لاحقاً' : message,
        );
      default:
        return ApiFailure(
          message: message.isEmpty ? 'حدث خطأ، كود: $statusCode' : message,
        );
    }
  }

  static String _extractMessage(dynamic data) {
    if (data is! Map<String, dynamic>) return '';

    // Try errors map first
    final errors = data[ApiConstant.errorsKey];
    if (errors is Map) {
      for (final entry in errors.entries) {
        final value = entry.value;
        if (value is List && value.isNotEmpty) {
          return value.first?.toString().trim() ?? '';
        }
        if (value is String && value.trim().isNotEmpty) return value.trim();
      }
    }

    // Try message key
    final message = data[ApiConstant.messageKey];
    if (message is String && message.trim().isNotEmpty) return message.trim();

    return '';
  }
}

enum DataSource {
  connectionTimeout,
  receiveTimeout,
  sendTimeout,
  badCertificate,
  connectionError,
  cancel,
  cacheError,
  noInternetConnection,
  unKnown,
}
