/// File Name : payment_history_ds.dart
/// Created by: Aatman Shah
/// Created Date : 9-JAN-2022
/// Purpose : payment history ds
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/payment_history_response.dart';

class PaymentHistoryDS {
  Stream<PaymentHistoryResponse> paymentHistoryDS() {
    return RestClient()
        .dio()
        .get(
          RestConstants.paymentHistory,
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
        return PaymentHistoryResponse.fromJson(response.data);
      },
    );
  }
}
