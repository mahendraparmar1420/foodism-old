/// File Name :my_image_update_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 19-September-2022
/// Purpose : Update Image Get state

import 'package:foodism/Screen/Edit%20Profile/edit_profile.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_response.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/my_image_update_response.dart';

import '../../../../base/base_ui_state.dart';

class MyImageUpdateState extends BaseUiState<MyImageUpdateResponse> {
  MyImageUpdateResponse? myImageUpdateResponse;

  MyImageUpdateState();

  /// Loading state
  MyImageUpdateState.loading() : super.loading();

  /// Completed state
  MyImageUpdateState.completed(MyImageUpdateResponse myImageUpdateResponse)
      : super.completed(data: myImageUpdateResponse);

  /// Error state
  MyImageUpdateState.error(
    dynamic exception, {
    this.myImageUpdateResponse,
  }) : super.error(exception);
}
