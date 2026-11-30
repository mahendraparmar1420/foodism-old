import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

import '../Constraint/rest_constants.dart';
import 'app_interceptor.dart';

/// File Name :rest_client.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 22-JULY-2022
/// Purpose : Main Api Class

class RestClient {
  static final _instance = RestClient._internal();

  Dio _dio = Dio();

  RestClient._internal() {
    _dio = Dio(BaseOptions(
      connectTimeout: 15000,
      receiveTimeout: 15000,
      baseUrl: RestConstants. baseURL,
      receiveDataWhenStatusError: true,
    ));

    _dio.options.contentType = Headers.formUrlEncodedContentType;

    _dio.interceptors.addAll([
      PrettyDioLogger(responseBody: true),
      // LogInterceptor(
      //   responseHeader: true,
      //   request: true,
      //   error: true,
      //   requestHeader: true,
      //   requestBody: true,
      //   responseBody: true,
      //
      // ),
       AppInterceptor()
    ]);

  }

  factory RestClient() {

    return _instance;
  }


  Dio dio() => _dio;
}
