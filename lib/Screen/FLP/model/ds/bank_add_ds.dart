/// File Name : bank_add_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 28-OCT-2022
/// Purpose : Storing User Bank Details
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/bank_add_request.dart';
import '../entity/bank_add_response.dart';

class UserBankAddDS {
  Stream<UserBankAddResponse> userBankAddDS(
      {required UserBankAddRequest userBankAddRequest}) {
    FormData formData = FormData.fromMap(userBankAddRequest.toJson());
    return RestClient()
        .dio()
        .post(
          RestConstants.userBankAdd,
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
        return UserBankAddResponse.fromJson(response.data);
      },
    );
  }
}
