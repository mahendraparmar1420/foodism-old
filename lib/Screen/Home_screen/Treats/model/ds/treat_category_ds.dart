/// File Name :treat_category_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 12-JAN-2023
/// Purpose : Treat Category
import 'package:dio/dio.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/treat_category_entity.dart';

class TreatCategoryDS {
  Stream<TreatCategoryResponse> treatCategoryDs() {
    return RestClient()
        .dio()
        .get(RestConstants.treatCategory,
            options: Options(headers: {
              "X-Authorization": RestConstants.appKey,
              "Authorization": "Bearer ${getUserToken()}",
              "Accept": "*/*"
            }))
        .asStream()
        .map(
      (response) {
        return TreatCategoryResponse.fromJson(response.data);
      },
    );
  }
}
