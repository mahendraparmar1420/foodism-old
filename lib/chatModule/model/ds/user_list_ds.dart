/// File Name : user_list_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 27-october-2022
/// Purpose : user list DS

import 'package:dio/dio.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/user_list_response.dart';


class UserListDS {
  Stream<userListResponse> userListDs({String? search}) {
    return RestClient()
        .dio()
        .get(
        "${RestConstants.userList}?q=${search}",
        options: Options(headers: {
          "X-Authorization":
          "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return userListResponse.fromJson(response.data);
      },
    );
  }
}
