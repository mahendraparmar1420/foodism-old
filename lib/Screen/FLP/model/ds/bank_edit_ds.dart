import 'package:dio/dio.dart';

import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/edit_bank_request.dart';
import '../entity/edit_bank_response.dart';

class UserBankEditDS {
  Stream<EditBankResponse> userBankEditDS(
      {required UserBankEditRequest userBankEditRequest, required int id}) {
    FormData formData = FormData.fromMap(userBankEditRequest.toJson());
    return RestClient()
        .dio()
        .put(
          "${RestConstants.editBank}/${id}/edit",
          data: formData,
          options: Options(headers: {
            "Accept": "*/*",
            "X-Authorization":
                "zbncLuQZqJV8013T3j9k5sRGwtqpclv9gxDOoH01TMdNPWHk6LzgEsQgpo4cX85C",
            "Authorization": "Bearer ${getUserToken()}",
          }),
        )
        .asStream()
        .map(
      (response) {
        return EditBankResponse.fromJson(response.data);
      },
    );
  }
}
