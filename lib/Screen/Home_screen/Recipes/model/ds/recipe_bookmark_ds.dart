/// File Name :recipe_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe List Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_addbookmark_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/recipe_bookmark.dart';

class RecipeBookMarkDs {
  Stream<RecipeBookMarkResponse> recipeBookMarkDs() {
    return RestClient()
        .dio()
        .get(RestConstants.recipeBookMark,
        options: Options(headers: {
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return RecipeBookMarkResponse.fromJson(response.data);
      },
    );
  }
}
