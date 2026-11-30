/// File Name :profile_filter_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 15-September-2022
/// Purpose : Profile Filter DS
import 'package:dio/dio.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';
import 'package:foodism/Screen/Search/model/entity/profile_filter_request.dart';
import 'package:foodism/Screen/Search/model/entity/profile_filter_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class ProfileFilterDS {
  Stream<ProfileFilterResponse> profileFilterDS({required ProfileFilterRequest profileFilterRequest}) {
    return RestClient()
        .dio()
        .get(RestConstants.profileFilter,
        queryParameters: profileFilterRequest.toJson(),
        options: Options(headers: getUserToken() == "" ?  RestHeaders.formGetWithOutAuthHeaders :{
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return ProfileFilterResponse.fromJson(response.data);
      },
    );
  }
}
