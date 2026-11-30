/// File Name :editprofile_ds.dart
/// Created by: Aatman Shah
/// Created Date : 03-September-2022
/// Purpose : edit profile ds

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/editprofile_request.dart';

class EditProfileDs {
  Stream<EditProfileResponse> editProfileDs(

      {required EditProfileRequest editProfileRequest}) {

    FormData formData = FormData.fromMap(editProfileRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .put(
     RestConstants.editProfile,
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
        return EditProfileResponse.fromJson(response.data);
      },
    );
  }
}