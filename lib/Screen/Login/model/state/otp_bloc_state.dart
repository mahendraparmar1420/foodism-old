/// File Name : otp_bloc_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 01-September-2022
/// Purpose : OTP Verification State


import 'package:foodism/Screen/Login/model/entity/otp_phone_response.dart';

import '../../../../base/base_ui_state.dart';



class OTPBlocState extends BaseUiState<OTPPhoneResponse> {
  OTPPhoneResponse? otpPhoneResponse;

  OTPBlocState();

  /// Loading state
  OTPBlocState.loading() : super.loading();

  /// Completed state
  OTPBlocState.completed(OTPPhoneResponse otpPhoneResponse)
      : super.completed(data: otpPhoneResponse);

  /// Error state
  OTPBlocState.error(
    dynamic exception, {
    this.otpPhoneResponse,
  }) : super.error(exception);
}
