/// File Name : Chatted list.dart
/// Created by: Hardik Dangar
/// Created Date : 18-October-2022
/// Purpose : chatted list DS


import 'package:dio/dio.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../../../Constraint/get_user_data.dart';
import '../entity/chattedlist_response.dart';

class ChattedUserListDS {
  Stream<ChattedListResponse> chattedListUserDS() {
    return RestClient()
        .dio()
        .get(RestConstants.chattedUserList,
       // queryParameters: profileFilterRequest.toJson(),
        options: Options(headers: getUserToken() == "" ?  RestHeaders.formGetWithOutAuthHeaders :{
          "X-Authorization":
          "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return ChattedListResponse.fromJson(response.data);
      },
    );
  }
}
