/// File Name : block_user_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 13-SEPT-2022
/// Purpose : For Block DS
import 'package:dio/dio.dart';
import 'package:foodism/Constraint/rest_constants.dart';
import 'package:foodism/Screen/Blocked%20Account/entity/block_user_request.dart';
import 'package:foodism/Screen/Blocked%20Account/entity/block_user_response.dart';

import '../../../Constraint/get_user_data.dart';
import '../../../base/rest_client.dart';

class BlockUserDS {
  Stream<BlockUserResponse> blockUserDs({required BlockUserRequest blockUserRequest}) {
    FormData formData = FormData.fromMap(blockUserRequest.toJson());
    return RestClient()
        .dio()
        .post(
          RestConstants.block,
          data: formData,
          options: Options(headers: {
            "Content-Type": "multipart/formdata",
            "X-Authorization":
            RestConstants.appKey,
            "Authorization": "Bearer ${getUserToken()}",
            "Accept": "*/*"
          }),
        )
        .asStream()
        .map(
      (response) {
        return BlockUserResponse.fromJson(response.data);
      },
    );
  }
}
