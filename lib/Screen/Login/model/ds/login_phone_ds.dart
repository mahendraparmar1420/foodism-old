import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/login_phone_request.dart';
import '../entity/login_phone_response.dart';

/// File Name :login_phone_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 01-September-2022
/// Purpose : Login With Phone

class LoginPhoneDS {
  Stream<LoginPhoneResponse> loginPhoneDS(

      {required LoginPhoneRequest loginPhoneRequest}) {

    FormData formData = FormData.fromMap(loginPhoneRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.login,
      data: formData,
      options: Options(headers:{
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
        return LoginPhoneResponse.fromJson(response.data);
      },
    );
  }
}
