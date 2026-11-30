import 'package:dio/dio.dart';
import 'package:foodism/Constraint/rest_constants.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../base/rest_client.dart';
import '../entity/treat_list_request.dart';
import '../entity/vlog_list_reponse.dart';

class TreatListDs {
  Stream<TreatListResponse> treatListDs(
      {required TreatListRequest treatListRequest}) {
    return RestClient()
        .dio()
        .get(
          RestConstants.treatList,
          queryParameters: treatListRequest.toJson(),
          options: Options(headers: {
            "Accept": "*/*",
            "X-Authorization": RestConstants.appKey,
            "Authorization": "Bearer ${getUserToken()}",
          }),
        )
        .asStream()
        .map(
      (response) {
        return TreatListResponse.fromJson(response.data);
      },
    );
  }
}
