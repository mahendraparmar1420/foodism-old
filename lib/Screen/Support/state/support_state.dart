/// File Name : support_state.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for support_state

import 'package:foodism/Screen/Support/entity/support_response.dart';

import '../../../base/base_ui_state.dart';

class SupportState extends BaseUiState<SupportResponse> {
  SupportResponse? supportResponse;

  SupportState();

  /// Loading state
  SupportState.loading() : super.loading();

  /// Completed state
  SupportState.completed(
      SupportResponse supportResponse)
      : super.completed(data: supportResponse);

  /// Error state
  SupportState.error(dynamic exception, {
    this.supportResponse,
  }) : super.error(exception);
}