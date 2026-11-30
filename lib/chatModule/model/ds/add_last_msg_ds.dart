/// File Name : add_last_msg_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 2-Nov-2022
/// Purpose : Add Last Msg

import 'package:dio/dio.dart';
import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/add_last_msg_response.dart';

class AddLastMsgDs {
  Stream<AddLastMsgResponse> addLastMsgDS({String? chatId,String? chatMsg,String? recId,String? msgType}) {

    return RestClient()
        .dio()
        .put(
      "${RestConstants.addLastMsg}?chat_id=${chatId}&chat_msg=${chatMsg}&receiver_id=${recId}&chat_type=${msgType}",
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
        return AddLastMsgResponse.fromJson(response.data);
      },
    );
  }
}
