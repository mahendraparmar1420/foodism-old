/// File Name :treat_view_count_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-JAN-2023
/// Purpose : Treat View Count Add Ds
import 'package:dio/dio.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/treat_view_count_request.dart';
import '../entity/treat_view_count_response.dart';

class TreatAddCountAddDS {
  Stream<TreatViewCountResponse> treatViewCountAddDS(
      {required TreatAddCountRequest treatAddCountRequest}) {
    FormData formData = FormData.fromMap(treatAddCountRequest.toJson());
    return RestClient()
        .dio()
        .post(RestConstants.treatViewCount,
            data: formData,
            options: Options(headers: {
              "X-Authorization": RestConstants.appKey,
              "Authorization": "Bearer ${getUserToken()}",
              "Accept": "*/*"
            }))
        .asStream()
        .map(
      (response) {
        return TreatViewCountResponse.fromJson(response.data);
      },
    );
  }
}
