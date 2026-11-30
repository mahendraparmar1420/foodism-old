/// File Name :suggestion_recipe_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-Dec-2022
/// Purpose : Suggestion Recipe Filter DS
import 'package:dio/dio.dart';
import 'package:foodism/Constraint/get_user_data.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/recipe_suggestion_request.dart';
import '../entity/suggestion_recipe_model.dart';

class RecipeSuggestionDS {
  Stream<SuggestionListModel> recipeSuggestionDS({required SuggestionRequest recipeSuggestionRequest}) {
    return RestClient()
        .dio()
        .get(RestConstants.recipeSuggestion,
        queryParameters: recipeSuggestionRequest.toJson(),
        options: Options(headers: getUserToken() == "" ?  RestHeaders.formGetWithOutAuthHeaders :{
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return SuggestionListModel.fromJson(response.data);
      },
    );
  }
}
