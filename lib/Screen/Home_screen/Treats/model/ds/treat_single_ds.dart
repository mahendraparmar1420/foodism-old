import 'package:dio/dio.dart';
import 'package:foodism/Constraint/rest_constants.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../base/rest_client.dart';
import '../entity/treat_single_response.dart';

class TreatSingleDs {
  Stream<TreatSingleResponse> treatSingleDs({required String id}) {
    return RestClient()
        .dio()
        .get(
          "${RestConstants.treatAddBookmark}$id",
          options: Options(headers: {
            "Accept": "*/*",
            "X-Authorization": RestConstants.appKey,
            "Authorization": "Bearer ${getUserToken()}",
          }),
        )
        .asStream()
        .map(
      (response) {
        return TreatSingleResponse.fromJson(response.data);
      },
    );
  }
}
