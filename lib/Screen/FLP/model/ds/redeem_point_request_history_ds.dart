/// File Name : redeem_point_request_history_list_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 6-JAN-2022
/// Purpose : redeem point request history list
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/redeem_point_request_history_response.dart';

class RedeemPointRequestHistoryListDS {
  Stream<UserRedeemRequestListingResponse> userRedeemHistoryListDS() {
    return RestClient()
        .dio()
        .get(
          RestConstants.redeemPointRequestHistory,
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
        print(response.toString());
        return UserRedeemRequestListingResponse.fromJson(response.data);
      },
    );
  }
}
