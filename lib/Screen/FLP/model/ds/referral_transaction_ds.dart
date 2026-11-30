/// File Name : referral_transaction_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 28-OCT-2022
/// Purpose : Referral User Bank Details
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/referral_transaction_response.dart';

class ReferralTransactionDS {
  Stream<UserTransaction> referralTransactionDS() {
    return RestClient()
        .dio()
        .get(
          RestConstants.getUserTransaction,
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
        return UserTransaction.fromJson(response.data);
      },
    );
  }
}
