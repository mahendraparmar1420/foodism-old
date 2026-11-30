/// File Name :recipe_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe List Ds
import 'package:dio/dio.dart';
import 'package:foodism/Constraint/get_user_data.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class RecipeListDS {
  Stream<RecipeListResponse> recipeListDS(
      {required RecipeListRequest recipeListRequest}) {
    return RestClient()
        .dio()
        .get(RestConstants.recipeList,
            queryParameters: recipeListRequest.toJson(),
            options: Options(headers: getUserToken() == "" ?  RestHeaders.formGetWithOutAuthHeaders : {
              "X-Authorization":
              RestConstants.appKey,
              "Authorization": "Bearer ${getUserToken()}",
              "Accept": "*/*"
            }))
        .asStream()
        .map(
      (response) {
        return RecipeListResponse.fromJson(response.data);
      },
    );
  }
}
