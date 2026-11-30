/// File Name :recipe_reaction_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 14-September-2022
/// Purpose : Recipe Reaction Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_reaction_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_reaction_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_removebookmark_responce.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/recipe_addbookmark_response.dart';

class RecipeReactionDs {
  Stream<RecipeReactionResponse> recipeReactionDS(
      {required RecipeReactionRequest reactionRequest}) {
    FormData formData = FormData.fromMap(reactionRequest.toJson());
    return RestClient()
        .dio()
        .put(RestConstants.recipeReaction,
        data: formData,
        options: Options(headers: {
          "Content-Type": "multipart/formdata",
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return RecipeReactionResponse.fromJson(response.data);
      },
    );
  }
}
