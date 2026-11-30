import 'package:dio/dio.dart';
import 'package:foodism/Constraint/rest_constants.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../base/rest_client.dart';
import '../entity/upload_image_response.dart';

class UploadImageDs {
  Stream<uploadImageResponse> uploadImageDs({String? key,String? contentType}) {
    return RestClient()
        .dio()
        .get(
      "${RestConstants.uploadImage}Key=$key&ContentType=$contentType",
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
        return uploadImageResponse.fromJson(response.data);
      },
    );
  }
}