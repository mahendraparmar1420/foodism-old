/// File Name :mobileNumberUpdatedDs.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for mobileNumberUpdatedDs

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Settings/entity/mobileNumberUpdatedResponse.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../base/rest_client.dart';
import '../entity/mobileNumberUpdatedRequest.dart';

class MobileNumberUpdatedDs {
  Stream<MobileNumberUpdatedResponse> mobileNumberUpdatedDs(

      {required MobileNumberUpdatedRequest mobileNumberUpdatedRequest}) {

    FormData formData = FormData.fromMap(mobileNumberUpdatedRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .put(
      RestConstants.mobileNumberUpdated,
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
        return MobileNumberUpdatedResponse.fromJson(response.data);
      },
    );
  }
}