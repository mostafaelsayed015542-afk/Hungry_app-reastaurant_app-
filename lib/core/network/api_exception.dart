import 'package:dio/dio.dart';
import 'package:restaurant_app/core/network/api_error.dart';

class ApiException {
  static ApiError handleError(DioError error) {
    final statuscode = error.response?.statusCode;
    final data = error.response?.data;
    if (data is Map<String, dynamic> && data['message'] != null) {
      return ApiError(messages: data['message'], statuscode: statuscode);
    }
    if (statuscode == 302) {
     throw ApiError(messages: 'This Email Already Taken');
    }
    switch (error.type) {
      case DioErrorType.connectionTimeout:
        return ApiError(messages: 'Bad Connection,please try again!');
      case DioErrorType.badResponse:
        return ApiError(messages: 'bad response ,please try again!');
      case DioErrorType.receiveTimeout:
        return ApiError(messages: 'receive time out ,please try again!');
      case DioErrorType.sendTimeout:
        return ApiError(messages: 'requist time out ,please try again!');
      default:
        return ApiError(messages: 'Something went wrong');
    }
  }
}
