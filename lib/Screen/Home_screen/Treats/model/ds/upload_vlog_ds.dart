import 'package:dio/dio.dart';
import 'package:foodism/Constraint/rest_constants.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../base/rest_client.dart';
import '../entity/upload_vlog_response.dart';

class UploadVlogDs {
  Stream<UploadVlogResponse> uploadVlogDs({
    String? title,
    String? coverPhoto,
    String? vlogType,
    String? location,
    String? videoURL,
    String? videoDesc,
    String? vlogCategory,
  }) {
    return RestClient()
        .dio()
        .post(
          "${RestConstants.uploadVlog}title=${title}&cover_photo=${coverPhoto}&treat_type=${vlogType}&location=${location}&video=${videoURL}&videodescription=${videoDesc}&treat_category=${vlogCategory}",
          options: Options(headers: {
            "Accept": "*/*",
            "X-Authorization": RestConstants.appKey,
            "Authorization": "Bearer ${getUserToken()}",
          }),
        )
        .asStream()
        .map(
      (response) {
        return UploadVlogResponse.fromJson(response.data);
      },
    );
  }
}
