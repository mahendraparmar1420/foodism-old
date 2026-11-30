/// File Name : following_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 05 - SEPT - 2022
/// Purpose : Get APi Data
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/following_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

class FollowingDs {
  Stream<FollowingResponse> followingDS() {
    return RestClient()
        .dio()
        .get(
          RestConstants.following,
          options: Options(headers: {
            "X-Authorization":
            RestConstants.appKey,
            "Authorization": "Bearer ${getUserToken()}",
            "Accept": "*/*"
          }),
        )
        .asStream()
        .map(
      (response) {
        return FollowingResponse.fromJson(response.data);
      },
    );
  }
}
