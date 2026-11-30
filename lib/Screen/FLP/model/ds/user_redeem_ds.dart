/// File Name : user_redeem_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 6-JAN-2022
/// Purpose : User Redeem ds
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/user_redeem_request.dart';
import '../entity/user_redeem_response.dart';

class UserRedeemAddDS {
  Stream<UserRedeemResponse> userRedeemDS(
      {required UserRedeemRequest userRedeemRequest}) {
    FormData formData = FormData.fromMap(userRedeemRequest.toJson());
    return RestClient()
        .dio()
        .post(
          RestConstants.userRedeem,
          data: formData,
          options: Options(headers: {
            "Accept": "*/*",
            "X-Authorization":
                "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
            "Authorization": "Bearer ${getUserToken()}",
          }),
        )
        .asStream()
        .map(
      (response) {

        return UserRedeemResponse.fromJson(response.data);
      },
    );
  }
}
