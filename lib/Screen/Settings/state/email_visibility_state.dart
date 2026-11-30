/// File Name : email_visibility_state.dart
/// Created by: Aatman shah
/// Created Date : 13-SEPT-2022
/// Purpose :for email_visibility_state

import 'package:foodism/Screen/Settings/entity/email_visibility_response.dart';

import '../../../base/base_ui_state.dart';

class EmailVisibilityState extends BaseUiState<EmailVisibilityResponse> {
  EmailVisibilityResponse? emailVisibilityResponse;

  EmailVisibilityState();

  /// Loading state
  EmailVisibilityState.loading() : super.loading();

  /// Completed state
  EmailVisibilityState.completed(
      EmailVisibilityResponse emailVisibilityResponse)
      : super.completed(data: emailVisibilityResponse);

  /// Error state
  EmailVisibilityState.error(dynamic exception, {
    this.emailVisibilityResponse,
  }) : super.error(exception);
}