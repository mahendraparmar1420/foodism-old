/// File Name :changeMobileVerifyState.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for changeMobileVerifyState

import 'package:foodism/Screen/Settings/entity/changeNumberVerify_response.dart';

import '../../../base/base_ui_state.dart';

class ChangeMobileVerifyState extends BaseUiState<ChangeMobileVerifyResponse> {
  ChangeMobileVerifyResponse? changeMobileVerifyResponse;

  ChangeMobileVerifyState();

  /// Loading state
  ChangeMobileVerifyState.loading() : super.loading();

  /// Completed state
  ChangeMobileVerifyState.completed(ChangeMobileVerifyResponse changeMobileVerifyResponse)
      : super.completed(data: changeMobileVerifyResponse);

  /// Error state
  ChangeMobileVerifyState.error(
      dynamic exception, {
        this.changeMobileVerifyResponse,
      }) : super.error(exception);
}