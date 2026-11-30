import 'package:dio/dio.dart';


import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../base/rest_client.dart';
import '../entity/city_response.dart';

class CityDs {
  Stream<CityResponse> cityDs() {
    return RestClient()
        .dio()
        .get(
      RestConstants.city,
      options: Options(headers: {
        "Accept": "*/*",
        "X-Authorization":
        RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
      }),
    )
        .asStream()
        .map(
          (response) {
        print("Responce is ===>>>>>>>>>>>>>>>>>>>>>>>>${response.statusCode}");
        return CityResponse.fromJson(response.data);
      },
    );
  }
}