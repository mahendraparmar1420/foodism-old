import 'package:foodism/Screen/Settings/entity/mobile_number_visibility_response.dart';

import '../../../base/base_ui_state.dart';

/// File Name : mobile_number_visibility_state.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for mobile_number_visibility_state

class MobileNumberVisibilityState extends BaseUiState<MobileNumberVisibilityResponse> {
  MobileNumberVisibilityResponse? mobileNumberVisibilityResponse;

  MobileNumberVisibilityState();

  /// Loading state
  MobileNumberVisibilityState.loading() : super.loading();

  /// Completed state
  MobileNumberVisibilityState.completed(MobileNumberVisibilityResponse mobileNumberVisibilityResponse)
      : super.completed(data: mobileNumberVisibilityResponse);

  /// Error state
  MobileNumberVisibilityState.error(
      dynamic exception, {
        this.mobileNumberVisibilityResponse,
      }) : super.error(exception);
}