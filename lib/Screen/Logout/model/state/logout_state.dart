/// File Name : logout_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 13-OCT-2022
/// Purpose : for logout User State

import 'package:foodism/Screen/Logout/model/entity/logoutResponse.dart';

import '../../../../base/base_ui_state.dart';

class LogOutState extends BaseUiState<LogoutResponse> {
  LogoutResponse? logoutResponse;

  LogOutState();

  /// Loading state
  LogOutState.loading() : super.loading();

  /// Completed state
  LogOutState.completed(LogoutResponse logoutResponse)
      : super.completed(data: logoutResponse);

  /// Error state
  LogOutState.error(
    dynamic exception, {
    this.logoutResponse,
  }) : super.error(exception);
}
