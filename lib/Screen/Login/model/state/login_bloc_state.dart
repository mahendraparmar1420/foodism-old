import '../../../../base/base_ui_state.dart';
import '../entity/login_phone_response.dart';

/// File Name : login_bloc_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 01-September-2022
/// Purpose : Login With Phone State


class LoginBlocState extends BaseUiState<LoginPhoneResponse> {
  LoginPhoneResponse? loginPhoneResponse;

  LoginBlocState();

  /// Loading state
  LoginBlocState.loading() : super.loading();

  /// Completed state
  LoginBlocState.completed(LoginPhoneResponse loginPhoneResponse)
      : super.completed(data: loginPhoneResponse);

  /// Error state
  LoginBlocState.error(
      dynamic exception, {
        this.loginPhoneResponse,
      }) : super.error(exception);
}
