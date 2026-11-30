/// File Name :event_view_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 12-September-2022
/// Purpose : Event View Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_list_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_list_response.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_view_response.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_request.dart';
import 'package:foodism/Screen/Home_screen/Recipes/model/entity/recipe_list_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class EventViewDs {
  Stream<EventViewResponse> eventViewDS(
      {required String url}) {
    return RestClient()
        .dio()
        .get("${RestConstants.showEvent}$url",
        options: Options(headers: RestHeaders.formGetWithOutAuthHeaders))
        .asStream()
        .map(
          (response) {
        return EventViewResponse.fromJson(response.data);
      },
    );
  }
}
