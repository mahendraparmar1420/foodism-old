/// File Name : host_event_ds.dart
/// Created by: Aatman Shah
/// Created Date : 9-SEPT-2022
/// Purpose : Host Event ds

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Host%20Events/entity/host_event_request.dart';
import 'package:foodism/Screen/Host%20Events/entity/host_event_response.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../base/rest_client.dart';

class HostEventDS {
  Stream<HostEventResponse> hostEventDS(

      {required HostEventRequest hostEventRequest}) {

    FormData formData = FormData.fromMap(hostEventRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.hostEvent,
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
        "X-Authorization":
        RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return HostEventResponse.fromJson(response.data);
      },
    );
  }
}