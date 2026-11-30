/// File Name : bank_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 27-OCT-2022
/// Purpose : Getting Bank List

import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/bank_list_response.dart';

class UserBankListDS {
  Stream<UserBankListResponse> ViewProfileDs() {
    return RestClient()
        .dio()
        .get(
      RestConstants.userBankList,
      options: Options(headers: {
        "Accept": "*/*",
        "X-Authorization":
        "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
        "Authorization": "Bearer ${getUserToken()}",
        // "Authorization": "Bearer """,
      }),
    )
        .asStream()
        .map(
          (response) {
        return UserBankListResponse.fromJson(response.data);
      },
    );
  }
}
