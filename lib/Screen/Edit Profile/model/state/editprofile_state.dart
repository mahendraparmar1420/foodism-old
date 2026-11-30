/// File Name :editprofile_state.dart
/// Created by: Aatman Shah
/// Created Date : 03-September-2022
/// Purpose : edit profile state

import 'package:foodism/Screen/Edit%20Profile/edit_profile.dart';
import 'package:foodism/Screen/Edit%20Profile/model/entity/editprofile_response.dart';

import '../../../../base/base_ui_state.dart';

class EditProfileState extends BaseUiState<EditProfileResponse> {
  EditProfileResponse? editProfileResponse;

  EditProfileState();

  /// Loading state
  EditProfileState.loading() : super.loading();

  /// Completed state
  EditProfileState.completed(EditProfileResponse editProfileResponse)
      : super.completed(data: editProfileResponse);

  /// Error state
  EditProfileState.error(
      dynamic exception, {
        this.editProfileResponse,
      }) : super.error(exception);
}