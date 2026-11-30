/// File Name : flp_eligibility_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 07-Nov-2022
/// Purpose : Get Flp User Eligibility DS
import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/flp_eligibility_response.dart';

class FLPEligibilityDs {
  Stream<FLPEligibilityResponse> flpEligibilityDs() {
    return RestClient()
        .dio()
        .get(
          RestConstants.flpUserEligibility,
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
        print(response.data);
        return FLPEligibilityResponse.fromJson(response.data);
      },
    );
  }
}
