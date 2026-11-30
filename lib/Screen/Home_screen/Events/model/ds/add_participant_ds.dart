/// File Name : add_participant_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 17-SEPT-2022
/// Purpose : Add Participant ds

import 'package:dio/dio.dart';
import 'package:foodism/Screen/Home_screen/Events/model/entity/add_participant_request.dart';
import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/add_participant_response.dart';

class AddParticipantDS {
  Stream<AddParticipantResponse> addParticipantDS({required AddParticipantRequest participantRequest}) {
    FormData formData = FormData.fromMap(participantRequest.toJson());
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.addParticipant,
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

        return AddParticipantResponse.fromJson(response.data);
      },
    );
  }
}