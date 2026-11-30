/// File Name :treat_add_reaction_ds.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 31-JAN-2023
/// Purpose : Treat Add Reaction Add Ds
import 'package:dio/dio.dart';

import '../../../../../Constraint/get_user_data.dart';
import '../../../../../Constraint/rest_constants.dart';
import '../../../../../base/rest_client.dart';
import '../entity/treat_add_reaction_request.dart';
import '../entity/treat_add_reaction_response.dart';

class TreatAddReactionAddDS {
  Stream<TreatAddReactionResponse> treatAddReactionDS(
      {required TreatReactionRequest treatReactionRequest}) {
    FormData formData = FormData.fromMap(treatReactionRequest.toJson());
    return RestClient()
        .dio()
        .put(RestConstants.treatAddReaction,
            data: formData,
            options: Options(headers: {
              "X-Authorization": RestConstants.appKey,
              "Authorization": "Bearer ${getUserToken()}",
              "Accept": "*/*"
            }))
        .asStream()
        .map(
      (response) {
        return TreatAddReactionResponse.fromJson(response.data);
      },
    );
  }
}
