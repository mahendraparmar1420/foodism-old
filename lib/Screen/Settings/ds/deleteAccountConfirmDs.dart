import 'package:dio/dio.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../Constraint/rest_constants.dart';
import '../../../Screen/Settings/entity/deleteAccountConfirmRequest.dart';
import '../../../Screen/Settings/entity/deleteAccountConfirmResponse.dart';
import '../../../base/rest_client.dart';

/// File Name :deleteAccountConfirmDs.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for deleteAccountConfirmDs

class DeleteAccountConfirmDs {
  Stream<DeleteAccountConfirmResponse> deleteAccountConfirmDs(
      /*{required DeleteAccountConfirmRequest deleteAccountConfirmRequest}*/) {
    // FormData formData = FormData.fromMap(deleteAccountConfirmRequest.toJson());
    // print(formData.fields.toString());
    return RestClient()
        .dio()
        .delete(
      RestConstants.deleteAccountConfirm,
      // data: formData,
      options: Options(headers: {
        "Content-Type": "multipart/formdata",
        "X-Authorization": RestConstants.appKey,
        "Authorization": "Bearer ${getUserToken()}",
        "Accept": "*/*"
      }),
    )
        .asStream()
        .map(
          (response) {
        return DeleteAccountConfirmResponse.fromJson(response.data);
      },
    );
  }
}
