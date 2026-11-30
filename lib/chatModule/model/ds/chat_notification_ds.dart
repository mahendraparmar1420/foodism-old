/// File Name : chat_notification_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 20-Oct-2022
/// Purpose : Chat Notification

import 'package:dio/dio.dart';
import 'package:foodism/chatModule/model/entity/chat_notification_response.dart';
import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

class ChatNotificationDS {
  Stream<chatNotificationResponse> chatNotificationDS({String? recId,String? chatId,String? msg,String? type}) {

    return RestClient()
        .dio()
        .put(
      "${RestConstants.chatNotification}?chat_id=$chatId&chat_msg=$msg&receiver_id=$recId&type=$type",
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
        return chatNotificationResponse.fromJson(response.data);
      },
    );
  }
}
