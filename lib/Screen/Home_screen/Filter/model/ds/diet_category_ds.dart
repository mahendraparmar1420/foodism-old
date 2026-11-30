/// File Name :diet_category_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 03-September-2022
/// Purpose : Diet Category Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/diet_category_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class DietCategoryDS {
  Stream<DietCategoryResponse> dietCategoryDS() {
    return RestClient()
        .dio()
        .get(RestConstants.foodPreferences,
            options: Options(headers: RestHeaders.formGetWithOutAuthHeaders))
        .asStream()
        .map(
      (response) {
        return DietCategoryResponse.fromJson(response.data);
      },
    );
  }
}
