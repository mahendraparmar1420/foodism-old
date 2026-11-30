/// File Name :my_image_update_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-September-2022
/// Purpose : Edit Profile Image DS

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_response.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_update_request.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_update_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/editprofile_request.dart';

class EditProfileImageDs {
  Stream<MyImageUpdateResponse> editProfileImageDs(
      {required MyImageUpdateRequest myImageUpdateRequest}) {
    FormData formData = FormData.fromMap(myImageUpdateRequest.toJson());
    return RestClient()
        .dio()
        .put(
          RestConstants.myImage,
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
        return MyImageUpdateResponse.fromJson(response.data);
      },
    );
  }
}
