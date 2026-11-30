/// File Name :recipe_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe List Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Account/model/entity/me_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';
import 'package:foodism/Screen/Profile%20View/model/entity/user_profile_following_response.dart';
import 'package:foodism/Screen/Profile%20View/model/entity/user_profile_subscribe_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class ProfileSubscribeDs {
  Stream<ProfileSubscribeResponse> profileSubscribeDs(
      {required String url}) {
    return RestClient()
        .dio()
        .get("${RestConstants.profileSubscribe}$url",
        options: Options(headers: RestHeaders.formGetWithOutAuthHeaders))
        .asStream()
        .map(
          (response) {
        return ProfileSubscribeResponse.fromJson(response.data);
      },
    );
  }
}
