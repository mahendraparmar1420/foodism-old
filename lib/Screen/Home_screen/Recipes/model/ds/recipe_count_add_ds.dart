/// File Name :recipe_count_add_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 22-September-2022
/// Purpose : Recipe Count Add DS
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_count_add_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_count_add_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_removebookmark_responce.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/recipe_addbookmark_response.dart';

class RecipeCountAddDs {
  Stream<RecipeAddCountResponse> recipeCountAddDs(
      {required RecipeAddCountRequest recipeAddCountRequest}) {
    FormData formData = FormData.fromMap(recipeAddCountRequest.toJson());
    return RestClient()
        .dio()
        .post(RestConstants.recipeCount,
        data: formData,
        options: Options(headers: {
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return RecipeAddCountResponse.fromJson(response.data);
      },
    );
  }
}
