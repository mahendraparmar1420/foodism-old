/// File Name : delete_chatted_user_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 9-Nov-2022
/// Purpose : Delete Chatted User

import 'package:dio/dio.dart';
import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/delete_chatted_user_response.dart';

class DeleteChattedUserDs {
  Stream<ChattedUserDeleteResponse> chattedUserDeleteDs({String? chatId}) {

    return RestClient()
        .dio()
        .delete(
      "${RestConstants.chattedUserDelete}?chat_id=$chatId",
      options: Options(headers:{
        "Content-Type": "multipart/formdata",
        "X-Authorization":
        "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return ChattedUserDeleteResponse.fromJson(response.data);
      },
    );
  }
}
