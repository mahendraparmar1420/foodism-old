/// File Name :dish_sort_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 03-September-2022
/// Purpose : Dish Sort Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/dish_type_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class DishSortDs {
  Stream<DishSortResponse> dishTypeDs() {
    return RestClient()
        .dio()
        .get(RestConstants.dishType,
            options: Options(headers: RestHeaders.formGetWithOutAuthHeaders))
        .asStream()
        .map(
      (response) {
        return DishSortResponse.fromJson(response.data);
      },
    );
  }
}
