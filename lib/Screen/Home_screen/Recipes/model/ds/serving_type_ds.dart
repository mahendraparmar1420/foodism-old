/// File Name :recipe_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe List Ds

import 'package:dio/dio.dart';
import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/serving_type_response.dart';

class ServingTypeDS {
  Stream<ServingTypeResponse> recipeBookMarkAddDS() {
    return RestClient()
        .dio()
        .get("${RestConstants.servingType}",
        options:Options(headers: {
          "Content-Type": "multipart/formdata",
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return ServingTypeResponse.fromJson(response.data);
      },
    );
  }
}
