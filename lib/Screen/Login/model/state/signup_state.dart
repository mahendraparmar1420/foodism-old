import 'package:foodism/Screen/Login/model/entity/signup_response.dart';

import '../../../../base/base_ui_state.dart';

/// File Name :signup_state.dart
/// Created by: Aatman shah
/// Created Date : 06-SEPT-2022
/// Purpose :for signup state


class SignupBlocState extends BaseUiState<SignupResponse> {
  SignupResponse? signupResponse;

  SignupBlocState();

  /// Loading state
  SignupBlocState.loading() : super.loading();

  /// Completed state
  SignupBlocState.completed(SignupResponse signupResponse)
      : super.completed(data: signupResponse);

  /// Error state
  SignupBlocState.error(
      dynamic exception, {
        this.signupResponse,
      }) : super.error(exception);
}