/// File Name :cuisine_preference.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 03-September-2022
/// Purpose : Cuisine Preference Category Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/cuisine_preference_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class CuisinePreferenceDs {
  Stream<CuisinesPreferenceResponse> cuisinesPreferenceDS() {
    return RestClient()
        .dio()
        .get(RestConstants.cuisinePreferences,
            options: Options(headers: RestHeaders.formGetWithOutAuthHeaders))
        .asStream()
        .map(
      (response) {
        return CuisinesPreferenceResponse.fromJson(response.data);
      },
    );
  }
}
