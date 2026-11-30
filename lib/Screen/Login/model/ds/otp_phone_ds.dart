/// File Name :otp_phone_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 01-September-2022
/// Purpose : OTP With Phone
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Login/model/entity/otp_phone_request.dart';
import 'package:foodism/Screen/Login/model/entity/otp_phone_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

class OTPPhoneDS {
  Stream<OTPPhoneResponse> otpPhoneDS(
      {required OTPPhoneRequest otpPhoneRequest}) {
    FormData formData = FormData.fromMap(otpPhoneRequest.toJson());
    return RestClient()
        .dio()
        .post(
          RestConstants.otpVerification,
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
        return OTPPhoneResponse.fromJson(response.data);
      },
    );
  }
}
