/// File Name :changeMobileVerifyDs.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for changeMobileVerifyDs

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Settings/entity/changeMobileVerify_request.dart';
import 'package:foodism/Screen/Settings/entity/changeNumberVerify_response.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../base/rest_client.dart';

class ChangeMobileVerifyDS {
  Stream<ChangeMobileVerifyResponse> changeMobileVerifyDS(

      {required ChangeMobileVerifyRequest changeMobileVerifyRequest}) {

    FormData formData = FormData.fromMap(changeMobileVerifyRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.changeMobileVerify,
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
        return ChangeMobileVerifyResponse.fromJson(response.data);
      },
    );
  }
}