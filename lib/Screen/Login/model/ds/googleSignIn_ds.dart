/// File Name :googleSignIn_ds.dart
/// Created by: Aatman shah
/// Created Date : 14-SEPT-2022
/// Purpose :for Google signIn ds

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Login/model/entity/googleSignin_request.dart';
import 'package:foodism/Screen/Login/model/entity/googleSignin_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

class GoogleSignInDS {
  Stream<GoogleSignInResponse> googleSignInDs(

      {required GoogleSignInRequest googleSignInRequest}) {

    FormData formData = FormData.fromMap(googleSignInRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.googleSignIn,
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
        return GoogleSignInResponse.fromJson(response.data);
      },
    );
  }
}