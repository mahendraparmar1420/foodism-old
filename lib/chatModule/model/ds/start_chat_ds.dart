/// File Name : start_chat_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 19-Oct-2022
/// Purpose : Start Chat

import 'package:dio/dio.dart';
import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/start_chat_response.dart';

class StartChatDS {
  Stream<ChatStartResponse> chatStartDS({String? recId}) {

    // FormData formData = FormData.fromMap(startChatRequest.toJson());
    // print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      "${RestConstants.startChat}?receiver_id=${recId}",
     // data: formData,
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
        return ChatStartResponse.fromJson(response.data);
      },
    );
  }
}
