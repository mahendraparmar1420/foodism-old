/// File Name :event_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 10-September-2022
/// Purpose : Event List Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_list_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_list_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class EventListDs {
  Stream<EventListResponse> eventListDs(
      {required EventListRequest eventListRequest}) {
    return RestClient()
        .dio()
        .get(RestConstants.eventList,
        queryParameters: eventListRequest.toJson(),
        options: Options(headers: getUserToken() == "" ?  RestHeaders.formGetWithOutAuthHeaders : {
          "X-Authorization":
          RestConstants.appKey,
          "Authorization": "Bearer ${getUserToken()}",
          "Accept": "*/*"
        }))
        .asStream()
        .map(
          (response) {
        return EventListResponse.fromJson(response.data);
      },
    );
  }
}
