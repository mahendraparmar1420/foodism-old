/// File Name : block_user_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 13-SEPT-2022
/// Purpose : For Block DS
import 'package:dio/dio.dart';
import 'package:foodism/Constraint/rest_constants.dart';
import 'package:foodism/Screen/User_Report/model/entity/user_report_request.dart';
import 'package:foodism/Screen/User_Report/model/entity/user_report_response.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../base/rest_client.dart';

class UserReportDs {
  Stream<UserReportResponse> userReportDs(
      {required UserReportRequest userReportRequest}) {
    FormData formData = FormData.fromMap(userReportRequest.toJson());
    return RestClient()
        .dio()
        .post(
          RestConstants.reportUser,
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
        return UserReportResponse.fromJson(response.data);
      },
    );
  }
}
