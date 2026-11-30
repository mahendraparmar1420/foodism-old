/// File Name : email_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 22-September-2022
/// Purpose : Login With Email

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Login/model/entity/email_request.dart';
import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/email_response.dart';


class LoginEmailDS {
  Stream<EmailLoginResponse> loginEmailDS(

      {required LoginEmailRequest loginEmailRequest}) {

    FormData formData = FormData.fromMap(loginEmailRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.emailLogin,
      data: formData,
      options: Options(headers:{
        "Content-Type": "multipart/formdata",
        "X-Authorization":
        RestConstants.appKey,
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return EmailLoginResponse.fromJson(response.data);
      },
    );
  }
}
