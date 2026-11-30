/// File Name :recipe_detailed_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 06-SEPT-2022
/// Purpose : Recipe List DS
import 'package:dio/dio.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/recipe_detailed_response.dart';

class RecipeDetailedDS {
  Stream<RecipeDetailedResponse> recipeDetailedDS({required String url}) {
    return RestClient()
        .dio()
        .get("${RestConstants.recipe}$url",
            options: Options(headers: {
              "X-Authorization":
              RestConstants.appKey,
              "Authorization": "Bearer ${getUserToken()}",
              "Accept": "*/*"
            }))
        .asStream()
        .map(
      (response) {
        return RecipeDetailedResponse.fromJson(response.data);
      },
    );
  }
}
