import 'package:dio/dio.dart';
import 'package:foodism/Screen/Settings/entity/mobile_number_visibility_request.dart';
import 'package:foodism/Screen/Settings/entity/mobile_number_visibility_response.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../base/rest_client.dart';

/// File Name :mobile_number_visibility_ds.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for Mobile Number Visibility ds

class MobileNumberVisibilityDs {
  Stream<MobileNumberVisibilityResponse> mobileNumberVisibilityDs(

      {required MobileNumberVisibilityRequest mobileNumberVisibilityRequest}) {

    FormData formData = FormData.fromMap(mobileNumberVisibilityRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .put(
      RestConstants.mobileNumberVisibility,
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
        return MobileNumberVisibilityResponse.fromJson(response.data);
      },
    );
  }
}