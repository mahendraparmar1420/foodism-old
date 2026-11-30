/// File Name :my_image_delete_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-September-2022
/// Purpose : Delete Image Get state

import 'package:foodism/Screen/Edit%20Profile/edit_profile.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_response.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_delete_response.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_update_response.dart';

import '../../../../base/base_ui_state.dart';

class MyImageDeleteState extends BaseUiState<MyImageDeleteResponse> {
  MyImageDeleteResponse? myImageDeleteResponse;

  MyImageDeleteState();

  /// Loading state
  MyImageDeleteState.loading() : super.loading();

  /// Completed state
  MyImageDeleteState.completed(MyImageDeleteResponse myImageDeleteResponse)
      : super.completed(data: myImageDeleteResponse);

  /// Error state
  MyImageDeleteState.error(
      dynamic exception, {
        this.myImageDeleteResponse,
      }) : super.error(exception);
}
