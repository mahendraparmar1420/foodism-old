/// File Name :unit_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 07-Sept-2022
/// Purpose : Dish Sort Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/unit_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class UnitDs {
  Stream<UnitResponse> unitDs() {
    return RestClient()
        .dio()
        .get(RestConstants.unit,
            options: Options(headers: RestHeaders.formGetWithOutAuthHeaders))
        .asStream()
        .map(
      (response) {
        return UnitResponse.fromJson(response.data);
      },
    );
  }
}
