/// File Name :treat_add_bookmark_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-DEC-2022
/// Purpose : Treat Remove Ds
import 'package:dio/dio.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/treat_remove_bookmark.dart';

class TreatRemoveBookMarkDS {
  Stream<TreatRemoveResponse> recipeBookMarkAddDS({required String url}) {
    return RestClient()
        .dio()
        .delete("${RestConstants.treatAddBookmark}$url/remove-bookmark",
            options: Options(headers: {
              "X-Authorization": RestConstants.appKey,
              "Authorization": "Bearer ${getUserToken()}",
              "Accept": "*/*"
            }))
        .asStream()
        .map(
      (response) {
        return TreatRemoveResponse.fromJson(response.data);
      },
    );
  }
}
