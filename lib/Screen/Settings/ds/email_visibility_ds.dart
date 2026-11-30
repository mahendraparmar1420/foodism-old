/// File Name :email_visibility_ds.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for Email Visibility ds

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Settings/entity/email_visibility_request.dart';
import 'package:foodism/Screen/Settings/entity/email_visibility_response.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../base/rest_client.dart';

class EmailVisibilityDs {
  Stream<EmailVisibilityResponse> emailVisibilityDs(

      {required EmailVisibilityRequest emailVisibilityRequest}) {

    FormData formData = FormData.fromMap(emailVisibilityRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .put(
      RestConstants.emailVisibility,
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
        return EmailVisibilityResponse.fromJson(response.data);
      },
    );
  }
}