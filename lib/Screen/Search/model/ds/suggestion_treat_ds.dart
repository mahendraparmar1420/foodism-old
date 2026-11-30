/// File Name :suggestion_treat_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 24-Jan-2023
/// Purpose : Suggestion Treat Filter DS
import 'package:dio/dio.dart';
import 'package:foodism/Constraint/get_user_data.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/recipe_suggestion_request.dart';
import '../entity/suggestion_treat_model.dart';

class TreatSuggestionDS {
  Stream<SuggestionTreatListModel> treatSuggestionDS({required SuggestionRequest recipeSuggestionRequest}) {
    return RestClient()
        .dio()
        .get(RestConstants.treatSuggestion,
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
        return SuggestionTreatListModel.fromJson(response.data);
      },
    );
  }
}
