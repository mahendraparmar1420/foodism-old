/// File Name : logout_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 13-OCT-2022
/// Purpose : LogOut DS

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Logout/model/entity/logoutResponse.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

class LogOutDS {
  Stream<LogoutResponse> logOutDS() {
    return RestClient()
        .dio()
        .post(
      RestConstants.logOut,
      options: Options(headers: {
        "Accept": "*/*",
        "X-Authorization":
        RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
      }),
    )
        .asStream()
        .map(
          (response) {
        return LogoutResponse.fromJson(response.data);
      },
    );
  }
}
