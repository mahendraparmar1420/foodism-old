/// File Name : auth_ds.dart
/// Created by: Aatman Shah
/// Created Date : 1-SEPT-2022
/// Purpose : Get APi Data

import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/me_response.dart';

class MeDs {
  Stream<MeResponse> ViewProfileDs() {
    return RestClient()
        .dio()
        .get(
      RestConstants.meLatest,
          options: Options(headers: {
            "Accept": "*/*",
            "X-Authorization":
            RestConstants.appKey,
            "Authorization": "Bearer ${getUserToken()}",
            // "Authorization": "Bearer """,
          }),
        )
        .asStream()
        .map(
      (response) {
        print("Responce is ===>>>>>>>>>>>>>>>>>>>>>>>>${response.statusCode}");
        return MeResponse.fromJson(response.data);
      },
    );
  }
}
