import 'package:dio/dio.dart';
import 'package:foodism/Constraint/rest_constants.dart';
import 'package:foodism/Screen/Blocked%20Account/entity/blocked_account_response.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../base/rest_client.dart';

class BlockedAccountDs {
  Stream<BlockedAccountResponse> BlockDs() {
    return RestClient()
        .dio()
        .get(
      RestConstants.blockedAccount,
      options: Options(headers: {
        "X-Authorization":
        RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        print("Responce is ===>>>>>>>>>>>>>>>>>>>>>>>>${response.statusCode}");
        return BlockedAccountResponse.fromJson(response.data);
      },
    );
  }
}