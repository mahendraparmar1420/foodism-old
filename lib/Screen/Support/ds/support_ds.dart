/// File Name :support_ds.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for Support ds

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Support/entity/support_request.dart';
import 'package:foodism/Screen/Support/entity/support_response.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../base/rest_client.dart';

class SupportDs {
  Stream<SupportResponse> supportDs(

      {required SupportRequest supportRequest}) {

    FormData formData = FormData.fromMap(supportRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.support,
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
        return SupportResponse.fromJson(response.data);
      },
    );
  }
}