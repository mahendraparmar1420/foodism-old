import '../../../../base/base_ui_state.dart';
import '../entity/login_phone_response.dart';

/// File Name : login_bloc_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 01-September-2022
/// Purpose : Login With Phone State


class ReSendOTPBlocState extends BaseUiState<LoginPhoneResponse> {
  LoginPhoneResponse? loginPhoneResponse;

  ReSendOTPBlocState();

  /// Loading state
  ReSendOTPBlocState.loading() : super.loading();

  /// Completed state
  ReSendOTPBlocState.completed(LoginPhoneResponse loginPhoneResponse)
      : super.completed(data: loginPhoneResponse);

  /// Error state
  ReSendOTPBlocState.error(
      dynamic exception, {
        this.loginPhoneResponse,
      }) : super.error(exception);
}
