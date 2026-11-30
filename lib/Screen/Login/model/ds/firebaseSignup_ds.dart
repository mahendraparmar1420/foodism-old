import 'package:dio/dio.dart';
import 'package:foodism/Screen/Login/model/entity/firebase_signup_request.dart';
import 'package:foodism/Screen/Login/model/entity/firebase_signup_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/firebaseLogin_response.dart';
import '../entity/login_phone_request.dart';
import '../entity/login_phone_response.dart';

/// File Name :firerbase_login_ds.dart
/// Created by: Aatman Shah
/// Created Date : 5/2/2024
/// Purpose : Login With Firebase

class FirebaseSignUpDS {
  Stream<FirebaseSignupResponse> fireBaseSignupDS(
      {required FirebaseSignupRequest firebaseSignupRequest}) {
    FormData formData = FormData.fromMap(firebaseSignupRequest.toJson());
    return RestClient()
        .dio()
        .post(
      RestConstants.firebaseSignup,
      data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
        "X-Authorization": RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return FirebaseSignupResponse.fromJson(response.data);
      },
    );
  }
}
