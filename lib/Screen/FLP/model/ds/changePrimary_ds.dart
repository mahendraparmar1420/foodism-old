/// File Name : bank_add_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 28-OCT-2022
/// Purpose : Storing User Bank Details
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/changePrimary_response.dart';

class ChangePrimaryDS {
  Stream<ChangePrimaryResponse> changePrimaryDS({required String bankId}) {
    return RestClient()
        .dio()
        .put(
          "${RestConstants.setPrimaryAccount}$bankId/primary",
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
        return ChangePrimaryResponse.fromJson(response.data);
      },
    );
  }
}
