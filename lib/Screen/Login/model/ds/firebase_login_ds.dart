import 'package:dio/dio.dart';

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

class FirebaseLoginDS {
  Stream<FirebaseLoginResponse> fireBaseLoginDS(
      {required LoginPhoneRequest loginPhoneRequest}) {
    FormData formData = FormData.fromMap(loginPhoneRequest.toJson());
    return RestClient()
        .dio()
        .post(
          RestConstants.firebaseLogin,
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
        return FirebaseLoginResponse.fromJson(response.data);
      },
    );
  }
}
