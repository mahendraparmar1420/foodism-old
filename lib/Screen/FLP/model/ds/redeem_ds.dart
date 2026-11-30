import 'package:dio/dio.dart';
import 'package:foodism/Constraint/rest_constants.dart';
import 'package:foodism/base/rest_client.dart';

import '../../../../Constraint/get_user_data.dart';
import '../entity/redeem_request.dart';
import '../entity/redeem_response.dart';

class RedeemDS {
  Stream<RedeemResponse> redeemDS({required RedeemRequest redeemRequest}) {
    FormData formData = FormData.fromMap(redeemRequest.toJson());
    return RestClient()
        .dio()
        .post(
          RestConstants.redeemPoints,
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
        return RedeemResponse.fromJson(response.data);
      },
    );
  }
}
