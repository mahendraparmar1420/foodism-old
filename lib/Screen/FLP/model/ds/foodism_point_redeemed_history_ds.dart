/// File Name : foodism_point_redeemed_history_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 9-JAN-2022
/// Purpose : foodism point redeemed history
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/foodism_point_redeemed_history_response.dart';

class FoodismPointRedeemedHistoryListDS {
  Stream<FoodismPointRedeemedHistoryResponse>
      FoodismPointRedeemHistoryListDS() {
    return RestClient()
        .dio()
        .get(
          RestConstants.foodismPointRedeemedHistory,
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
        return FoodismPointRedeemedHistoryResponse.fromJson(response.data);
      },
    );
  }
}
