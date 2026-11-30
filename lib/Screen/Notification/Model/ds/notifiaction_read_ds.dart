/// File Name :notification_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 20-December-2022
/// Purpose : Notification List Ds
import 'package:dio/dio.dart';
import 'package:foodism/Constraint/get_user_data.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/notification_read_request.dart';
import '../entity/notification_read_response.dart';

class NotificationReadDS {
  Stream<NotificationReadResponse> notificationReadDS({ required String id ,required NotificationReadRequest notificationReadRequest}) {
    FormData formData = FormData.fromMap(notificationReadRequest.toJson());
    return RestClient()
        .dio()
        .put("${RestConstants.readNotification}$id",
            data: formData,
            options: Options(
                headers: getUserToken() == ""
                    ? RestHeaders.formGetWithOutAuthHeaders
                    : {
                        "X-Authorization": RestConstants.appKey,
                        "Authorization": "Bearer ${getUserToken()}",
                        "Accept": "*/*"
                      }))
        .asStream()
        .map(
      (response) {
        return NotificationReadResponse.fromJson(response.data);
      },
    );
  }
}
