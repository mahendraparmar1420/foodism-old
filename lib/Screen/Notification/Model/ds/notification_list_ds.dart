/// File Name :notification_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 20-December-2022
/// Purpose : Notification List Ds
import 'package:dio/dio.dart';
import 'package:foodism/Constraint/get_user_data.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/notification_list_request.dart';
import '../entity/notification_list_response.dart';

class NotificationListDS {
  Stream<NotificationListResponse> notificationListDS(
      {required NotificationListRequest notificationListRequest}) {
    return RestClient()
        .dio()
        .get(RestConstants.notification,
        queryParameters: notificationListRequest.toJson(),
        options: Options(headers: getUserToken() == "" ?  RestHeaders.formGetWithOutAuthHeaders : {
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return NotificationListResponse.fromJson(response.data);
      },
    );
  }
}
