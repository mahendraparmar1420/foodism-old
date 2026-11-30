/// File Name : add_participant_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 17-SEPT-2022
/// Purpose : Add Participant ds

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/add_participant_request.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/participate_list_response.dart';
import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/add_participant_response.dart';

class ParticipateListDS {
  Stream<ParticipateListResponse> participateListDS({required String id}) {
    return RestClient()
        .dio()
        .get(
      "${RestConstants.participateList}$id/participant",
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

        return ParticipateListResponse.fromJson(response.data);
      },
    );
  }
}