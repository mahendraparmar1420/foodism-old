/// File Name : follow_add_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 05 - SEPT - 2022
/// Purpose : Follow User
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/follow_add_response.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/follow_request.dart';
import 'package:foodism/Screen/Following%20Page/model/entity/following_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

class FollowDs {
  Stream<FollowResponse> followingDS({required FollowRequest followRequest}) {
    return RestClient()
        .dio()
        .put(
      RestConstants.follow,
      data: followRequest.toJson(),
      options: Options(headers: {
        "X-Authorization":
        RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    ).asStream()
        .map(
          (response) {
        return FollowResponse.fromJson(response.data);
      },
    );
  }
}
