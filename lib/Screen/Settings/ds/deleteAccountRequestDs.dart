/// File Name :deleteAccountRequestDs.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for deleteAccountRequestDs

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Settings/entity/deleteAccountReqResponse.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../base/rest_client.dart';

class DeleteAccountRequestDs {
  Stream<DeleteAccountResponse> deleteAccountState() {
    return RestClient()
        .dio()
        .get(
          RestConstants.deleteAccountRequest,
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
        return DeleteAccountResponse.fromJson(response.data);
      },
    );
  }
}
