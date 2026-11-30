/// File Name :recipe_list_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 02-September-2022
/// Purpose : Recipe List Ds

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Account/model/entity/me_response.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';

class ProfileDs {
  Stream<MeResponse> profileDs(
      {required String url}) {
    return RestClient()
        .dio()
        .get("${RestConstants.profileData}$url",
        options: Options(headers: RestHeaders.formGetWithOutAuthHeaders))
        .asStream()
        .map(
          (response) {
        return MeResponse.fromJson(response.data);
      },
    );
  }
}
