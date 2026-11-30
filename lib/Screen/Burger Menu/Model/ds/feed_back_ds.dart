/// File Name : feed_back_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 04-OCT-2022
/// Purpose : Feed Back ds

import 'package:dio/dio.dart';
import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/feed_back_request.dart';
import '../entity/feed_back_response.dart';


class FeedBackDS {
  Stream<FeedBackResponse> feedBackDS({required FeedBackRequest feedBackRequest}) {

    FormData formData = FormData.fromMap(feedBackRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.userFeedBack,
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
        return FeedBackResponse.fromJson(response.data);
      },
    );
  }
}