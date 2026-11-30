import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:foodism/Constraint/string_constraint.dart';
import '../Constraint/shared_preferences_constraint.dart';
import '../Utils/app_utils.dart';
import '../main.dart';
import '../no_internet.dart';
import 'error_response_exception.dart';
import 'network_exception.dart';

/// Interceptor for the app
class AppInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    return super.onRequest(options, handler);
  }

  getToken() async {
    String token =
        SharedPref.localStorage.getString(SharedPrefConstraint.token) ?? "";
    return token;
  }


  // onError (DioError e, handler) {
  // // Do something with response error
  // return  handler.next(e);//continue
  // // If you want to resolve the request with some custom data，
  // // you can resolve a `Response` object eg: `handler.resolve(response)`.
  // }

  @override
  Future onError( error,  handler) async {
    // Check if error is of time out error
    if (error.type == DioErrorType.sendTimeout ||
        error.type == DioErrorType.connectTimeout ||
        error.type == DioErrorType.receiveTimeout) {
      return ServerConnectionException(StringConstraint.serverError);
    }

    // Check if the error is regarding no internet connection.
    if (error.type == DioErrorType.other && error.error is SocketException) {
      print("No internet:::::::::::::::::::::");
      AppUtils.instance.pushScreen(navigatorKey.currentContext!, NoInternet());
      return NoInternetException();
    }

    if (error.response!.statusCode == 401) {
      print("Authorization Error");
      return handler.resolve(error.response!);
    }

    if (error.response!.statusCode == 500 || error.response!.statusCode == 502) {
      print("${error.response!.statusCode}");
      return handler.resolve(error.response!);
    }

    if (error.response!.statusCode == 422) {
      print("422 Error Arrived");
      return handler.resolve(error.response!);
    }

    /// Check if server responded with non-success status code.
    /// In this case, we will check if we got a specific error
    /// from API to display to the user.
    if (error.type == DioErrorType.response) {
      NetworkException networkException = _getErrorObject(error.response);
      print("dnwoindiwo ${networkException.response}");
      return handler.next(error);
    }
    // return error;
  }

  /// Parses the response to get the error object if any
  /// from the API response based on status code.
  NetworkException _getErrorObject(dynamic response) {
    final responseData = response.data;
    if (responseData != null && responseData is Map) {
      if (responseData.containsKey('message')) {
        return NetworkException(
          responseData['message'] ?? StringConstraint.somethingWrong2,
          code: response.statusCode!,
        );
      }
    }

    return throw FetchDataException(
        '${StringConstraint.errorStatusCodeText} : ${response.statusCode}');
  }

  @override
   onResponse(Response response, ResponseInterceptorHandler handler) {
    return handler.next(response);

  }

  // Future<dynamic> _response(Response<dynamic> response) async {
  //   print("X10$response");
  //   var responseJson = Map<String, dynamic>.from(response.data);
  //   print("X11");
  //   String message = responseJson["message"] ?? null;
  //
  //   print("X12");
  //   if (responseJson["success"] ?? false) {
  //     print("X13");
  //     return responseJson;
  //   }
  //
  //   if (responseJson["error"] == false ? false : true) {
  //     print("X14");
  //     return responseJson;
  //   }
  //
  //   // return responseJson;
  //
  //   // if (responseJson["error"] ?? false) {
  //   //   if (responseJson["status"] == 500) {
  //   //     if ((responseJson['info'] != null) &&
  //   //         (responseJson["info"]['error'] != null ?? false)) {
  //   //       message = responseJson["info"]['error'];
  //   //     }
  //   //   }
  //   // }
  //   // print("X15");
  //   // throw ErrorResponseException(null, message);
  // }
}
