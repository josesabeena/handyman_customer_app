import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart' hide Response;
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import '../modules/auth/view/loginView.dart';
import 'api_url.dart';

String? bearerToken;

class APIResponse {
  String? message;
  dynamic responseBody;
  int? responseCode;

  APIResponse({this.message, this.responseBody, this.responseCode});
}

class APIProvider {
  late Dio _client;
  static APIProvider get instance => APIProvider();

  APIProvider() {
    _client = Dio(BaseOptions(baseUrl: ApiUrl.uaturl));
    _client.interceptors.add(
      PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
      ),
    );
    _updateHeaders();
  }

  void _updateHeaders() {
    _client.options.headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer ${bearerToken?.toString() ?? ''}',
    };
  }

  Future<bool> _isConnected() async {
    final connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  Future<APIResponse> _handleNetworkCheck(
    Future<Response> Function() apiCall,
  ) async {
    if (await _isConnected()) {
      try {
        final response = await apiCall();
        return _handleAPIResponse(response);
      } on DioError catch (e) {
        return _handleAPIException(e);
      } catch (e) {
        return APIResponse(message: 'An unexpected error occurred');
      }
    } else {
      return APIResponse(message: 'No internet connection');
    }
  }

  Future<APIResponse> get(String endPoint) async {
    return _handleNetworkCheck(() => _client.get(endPoint));
  }

  Future<APIResponse> post(String endPoint, dynamic body) async {
    return _handleNetworkCheck(() => _client.post(endPoint, data: body));
  }

  Future<APIResponse> delete(String endPoint) async {
    return _handleNetworkCheck(() => _client.delete(endPoint));
  }

  APIResponse _handleAPIResponse(Response response) {
    if (response.statusCode == 200) {
      // Optional success toast/snackbar
      // Get.snackbar('Success', 'Request completed successfully');

      return APIResponse(
        responseBody: response.data,
        responseCode: response.statusCode,
      );
    } else {
      final msg = 'Something went wrong [Error Code: ${response.statusCode}]';

      Get.snackbar(
        'Error',
        msg,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      return APIResponse(message: msg, responseCode: response.statusCode);
    }
  }

  APIResponse _handleAPIException(DioException e) {
    String errorMessage = 'Unexpected error occurred';

    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        errorMessage = 'Connection timeout';
        break;
      case DioExceptionType.receiveTimeout:
        errorMessage = 'Receive timeout';
        break;
      case DioExceptionType.sendTimeout:
        errorMessage = 'Send timeout';
        break;
      case DioExceptionType.badResponse:
        final data = e.response?.data;
        if (data != null && data is Map<String, dynamic>) {
          errorMessage = data['message'] ?? 'Something went wrong';
        }
        break;
      case DioExceptionType.cancel:
        errorMessage = 'Request was cancelled';
        break;
      case DioExceptionType.connectionError:
        errorMessage = 'Network connection error';
        break;
      case DioExceptionType.unknown:
      default:
        if (e.error is SocketException) {
          errorMessage = 'No internet connection';
        }
    }

    // Only show if context is available
    Future.delayed(Duration.zero, () {
      Get.snackbar(
        'Error',
        errorMessage,
        backgroundColor: Colors.red,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      Get.offAll(LoginScreen());
    });

    return APIResponse(
      message: errorMessage,
      responseCode: e.response?.statusCode,
    );
  }

  /* 
  APIResponse _handleAPIResponse(Response response) {
    if (response.statusCode == 200) {
      return APIResponse(
        responseBody: response.data,
        responseCode: response.statusCode,
      );
    } else {
      return APIResponse(
        message: 'Something went wrong [Error Code: ${response.statusCode}]',
        responseCode: response.statusCode,
      );
    }
  }

  APIResponse _handleAPIException(DioException e) {
    print("e===>$e");
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return APIResponse(message: 'Connection timeout');
      case DioExceptionType.receiveTimeout:
        return APIResponse(message: 'Receive timeout');
      case DioExceptionType.sendTimeout:
        return APIResponse(message: 'Send timeout');
      case DioExceptionType.badResponse:
        final apiMessage =
            e.response?.data is Map
                ? e.response?.data['message'] ?? 'Something went wrong'
                : 'Something went wrong';
        print("error response$apiMessage");
        return APIResponse(
          message: apiMessage,
          responseCode: e.response?.statusCode,
        );
      case DioExceptionType.cancel:
        return APIResponse(message: 'Request was cancelled');
      case DioExceptionType.connectionError:
        return APIResponse(message: 'Network connection error');
      case DioExceptionType.unknown:
      default:
        if (e.error is SocketException) {
          return APIResponse(message: 'No internet connection');
        } else {
          return APIResponse(message: 'Unexpected error occurred');
        }
    }
  }

 */
}
