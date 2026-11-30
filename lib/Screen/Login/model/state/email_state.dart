/// File Name : email_state.dart
/// Created by: Hardik
/// Created Date : 22-September-2022
/// Purpose : Login With Email State

import '../../../../base/base_ui_state.dart';
import '../entity/email_response.dart';

class LoginEmailState extends BaseUiState<EmailLoginResponse> {
  EmailLoginResponse? emailLoginResponse;

  LoginEmailState();

  /// Loading state
  LoginEmailState.loading() : super.loading();

  /// Completed state
  LoginEmailState.completed(EmailLoginResponse emailLoginResponse)
      : super.completed(data: emailLoginResponse);

  /// Error state
  LoginEmailState.error(
      dynamic exception, {
        this.emailLoginResponse,
      }) : super.error(exception);
}
