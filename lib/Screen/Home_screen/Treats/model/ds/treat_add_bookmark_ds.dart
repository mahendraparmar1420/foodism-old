/// File Name :treat_add_bookmark_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-DEC-2022
/// Purpose : Treat Add Ds
import 'package:dio/dio.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/treat_add_bookmark.dart';

class TreatAddBookMarkDS {
  Stream<TreatAddResponse> recipeBookMarkAddDS({required String url}) {
    return RestClient()
        .dio()
        .put("${RestConstants.treatAddBookmark}$url/add-bookmark",
            options: Options(headers: {
              "X-Authorization": RestConstants.appKey,
              "Authorization": "Bearer ${getUserToken()}",
              "Accept": "*/*"
            }))
        .asStream()
        .map(
      (response) {
        return TreatAddResponse.fromJson(response.data);
      },
    );
  }
}
