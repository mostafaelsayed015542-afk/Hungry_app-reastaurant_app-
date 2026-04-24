import 'package:dio/dio.dart';
import 'package:restaurant_app/core/network/api_exception.dart';
import 'package:restaurant_app/core/network/dio_client.dart';

class ApiService {
  DioClient _dioClient = DioClient();

  Future<dynamic> get(String endpoint) async {
    try {
      final response = await _dioClient.dio.get(endpoint);
      return response.data;
    } on DioError catch (e) {
      return ApiException.handleError(e);
    }
  }

  Future<dynamic> post(String endpoint, dynamic body) async {
    try {
      final response = await _dioClient.dio.post(endpoint, data: body);
      return response.data;
    } on DioError catch (e) {
      return ApiException.handleError(e);
    }
  }

  Future<dynamic> put(String endpoint, dynamic body) async {
    try {
      final response = await _dioClient.dio.put(endpoint, data: body);
      return response.data;
    } on DioError catch (e) {
      return ApiException.handleError(e);
    }
  }

  Future<dynamic> delete(String endpoint, dynamic body) async {
    try {
      final response = await _dioClient.dio.delete(endpoint, data: body);
      return response.data;
    } on DioError catch (e) {
      return ApiException.handleError(e);
    }
  }
}
