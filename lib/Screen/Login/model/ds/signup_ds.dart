import 'package:dio/dio.dart';
import 'package:foodism/Screen/Login/model/entity/signup_request.dart';
import 'package:foodism/Screen/Login/model/entity/signup_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

/// File Name :signup_ds.dart
/// Created by: Aatman shah
/// Created Date : 06-SEPT-2022
/// Purpose :for signup ds

class SignupDS {
  Stream<SignupResponse> signupDS({required SignupRequest signupRequest}) {

    FormData formData = FormData.fromMap(signupRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.signUp,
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
        return SignupResponse.fromJson(response.data);
      },
    );
  }
}