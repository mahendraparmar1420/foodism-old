/// File Name : getUserBalance_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-OCT-2022
/// Purpose : Get User Balance Data Set
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/getUserBalanceResponse.dart';

class GetUSerBalanceDS {
  Stream<UserBalanceResponse> getUserBalanceDS() {
    return RestClient()
        .dio()
        .get(
          RestConstants.getUserBalance,
          options: Options(headers: {
            "Accept": "*/*",
            "X-Authorization":
                "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
            "Authorization": "Bearer ${getUserToken()}",
            // "Authorization": "Bearer MzAwNQ.4_1IojFO_HNyhTroFHWtgWVq0xoUKon9F9AWYxsvBeES0CLaIJLlk1Nea0Wa",
          }),
        )
        .asStream()
        .map(
      (response) {
        return UserBalanceResponse.fromJson(response.data);
      },
    );
  }
}
