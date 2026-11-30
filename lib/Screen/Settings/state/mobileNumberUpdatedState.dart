/// File Name :mobileNumberUpdatedState.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for mobileNumberUpdatedState

import '../../../base/base_ui_state.dart';
import '../entity/mobileNumberUpdatedResponse.dart';

class MobileNumberUpdatedState extends BaseUiState<MobileNumberUpdatedResponse> {
  MobileNumberUpdatedResponse? mobileNumberUpdatedResponse;

  MobileNumberUpdatedState();

  /// Loading state
  MobileNumberUpdatedState.loading() : super.loading();

  /// Completed state
  MobileNumberUpdatedState.completed(MobileNumberUpdatedResponse mobileNumberUpdatedResponse)
      : super.completed(data: mobileNumberUpdatedResponse);

  /// Error state
  MobileNumberUpdatedState.error(
      dynamic exception, {
        this.mobileNumberUpdatedResponse,
      }) : super.error(exception);
}