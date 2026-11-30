import 'package:dio/dio.dart';
import 'package:foodism/Screen/Login/model/entity/country_code_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';

/// File Name :country_code_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-OCT-2022
/// Purpose : for Country Code DS

class CountryCodeDS {
  Stream<CountryCodeResponse> countryCodeDS() {
    return RestClient()
        .dio()
        .get(
      RestConstants.phoneCountryCode,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
        "X-Authorization":
        "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return CountryCodeResponse.fromJson(response.data);
      },
    );
  }
}