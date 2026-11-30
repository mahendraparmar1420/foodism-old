/// File Name : add_recipe_ds.dart
/// Created by: Hardik Dangar
/// Created Date : 15-SEPT-2022
/// Purpose : Add Recipe ds

import 'package:dio/dio.dart';
import '../../../../Constraint/get_user_data.dart';
import '../../../../Constraint/rest_constants.dart';
import '../../../../base/rest_client.dart';
import '../entity/add_recipe_responce.dart';

class AddRecipeDS {
  Stream<AddRecipeResponse> addRecipeDS({required FormData formData}) {
    print(formData.fields.toString());
    return RestClient()
        .dio()
        .post(
      RestConstants.addRecipe,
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

            print("Response ==>>> ${response.data}");
        return AddRecipeResponse.fromJson(response.data);
      },
    );
  }
}