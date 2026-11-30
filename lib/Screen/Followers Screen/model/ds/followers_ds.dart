/// File Name : auth_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 22-JULY-2022
/// Purpose : Get APi Data
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Followers%20Screen/model/entity/followers_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

class SubscribeDs {
  Stream<SubscribeResponse> subScribeDS() {
    return RestClient()
        .dio()
        .get(
          RestConstants.followers,
          options: Options(headers: {
            "X-Authorization": RestConstants.appKey,
            "Authorization": "Bearer ${getUserToken()}",
            "Accept": "*/*"
          }),
        )
        .asStream()
        .map(
      (response) {
        return SubscribeResponse.fromJson(response.data);
      },
    );
  }
}
