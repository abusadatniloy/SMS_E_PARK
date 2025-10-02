import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sms_e_park/core/app_constants.dart';

/// this class is intended for consuming api request

final dioProvider = Provider<Dio>((ref) {
  return Dio();
});

final apiUtilsProvider = Provider<ApiUtils>((ref) {
  return ApiUtils(dio: ref.watch(dioProvider));
});

class ApiUtils {
  final Dio dio;
  late final void Function() tokenExpired;

  ApiUtils({required this.dio}){_configureDio();}

  void _configureDio() {
    dio.options.baseUrl = ApiInfoConstants.baseUrl;
    dio.interceptors.add(InterceptorsWrapper(
        // onRequest: (options, handler) {},
        // onResponse: (response, handler) {},
        onError: (exception, handler) {
         final errorMessage = _handleError(exception);
         handler.reject(exception.copyWith(error: errorMessage));
        }));
    (dio.httpClientAdapter as DefaultHttpClientAdapter).onHttpClientCreate =
        (HttpClient client) {
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };
  }


  void addTokenInHeader(String token){
    dio.options.headers['Authorization'] = 'Bearer $token';
  }

  void clearTokenInHeader(){
    dio.options.headers['Authorization'] = '';
  }

  String _handleError(DioException error) {
    String errorMessage = "An unknown error occurred";

    if (error.type == DioExceptionType.badResponse) {
      switch (error.response?.statusCode) {
        case 400:
          errorMessage = "Bad request, please try again";
          break;
        case 401:
          errorMessage = "Unauthorized, please check your credentials";
          tokenExpired.call();
          break;
        case 403:
          errorMessage = "Forbidden, you don't have access";
          break;
        case 404:
          errorMessage = "Not found, please check the endpoint";
          break;
        case 500:
          errorMessage = "Internal server error, please try again later";
          break;
        default:
          errorMessage = "Received invalid status code: ${error.response?.statusCode}";
          break;
      }
    } else if (error.type == DioExceptionType.connectionTimeout) {
      errorMessage = "Connection timeout, please check your internet connection";
    } else if (error.type == DioExceptionType.sendTimeout) {
      errorMessage = "Send timeout, please try again";
    } else if (error.type == DioExceptionType.receiveTimeout) {
      errorMessage = "Receive timeout, please try again";
    } else if (error.type == DioExceptionType.unknown) {
      errorMessage = "Network error, please check your internet connection";
    }

    return errorMessage;
  }
}




