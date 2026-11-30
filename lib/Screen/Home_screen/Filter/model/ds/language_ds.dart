/// File Name :language_ds.dart
/// Created by: Aatman Shah
/// Created Date : 03-September-2022
/// Purpose : Language Ds
import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Filter/model/entity/language_response.dart';

import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class LanguageDs {
  Stream<LanguageResponse> languageDS() {
    return RestClient()
        .dio()
        .get(RestConstants.language,
        options: Options(headers: RestHeaders.formGetWithOutAuthHeaders))
        .asStream()
        .map(
          (response) {
        return LanguageResponse.fromJson(response.data);
      },
    );
  }
}