/// File Name :googleSignIn_state.dart
/// Created by: Aatman shah
/// Created Date : 14-SEPT-2022
/// Purpose :for Google SignIn state

import 'package:foodism/Screen/Login/model/entity/googleSignin_response.dart';

import '../../../../base/base_ui_state.dart';

class GoogleSignInState extends BaseUiState<GoogleSignInResponse> {
  GoogleSignInResponse? googleSignInResponse;

  GoogleSignInState();

  /// Loading state
  GoogleSignInState.loading() : super.loading();

  /// Completed state
  GoogleSignInState.completed(GoogleSignInResponse googleSignInResponse)
      : super.completed(data: googleSignInResponse);

  /// Error state
  GoogleSignInState.error(
      dynamic exception, {
        this.googleSignInResponse,
      }) : super.error(exception);
}