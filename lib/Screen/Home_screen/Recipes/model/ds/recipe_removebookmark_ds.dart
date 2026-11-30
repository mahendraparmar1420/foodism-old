/// File Name :recipe_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe List Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_removebookmark_responce.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class RecipeBookMarkRemoveDS {
  Stream<RecipeRemoveBookMarkResponse> recipeBookMarkRemoveDS(
      {required String url}) {
    return RestClient()
        .dio()
        .delete("${RestConstants.recipe}$url",
        options: Options(headers: {
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
            print("Response is =====>>>> ${response.statusCode} ${response.data}   ");
        return RecipeRemoveBookMarkResponse.fromJson(response.data);
      },
    );
  }
}
