import 'package:foodism/Screen/Settings/entity/deleteAccountConfirmResponse.dart';

import '../../../base/base_ui_state.dart';

/// File Name :deleteAccountConfirmState.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for deleteAccountConfirmState

class DeleteAccountConfirmState extends BaseUiState<DeleteAccountConfirmResponse> {
  DeleteAccountConfirmResponse? deleteAccountConfirmResponse;

  DeleteAccountConfirmState();

  /// Loading state
  DeleteAccountConfirmState.loading() : super.loading();

  /// Completed state
  DeleteAccountConfirmState.completed(DeleteAccountConfirmResponse deleteAccountConfirmResponse)
      : super.completed(data: deleteAccountConfirmResponse);

  /// Error state
  DeleteAccountConfirmState.error(
      dynamic exception, {
        this.deleteAccountConfirmResponse,
      }) : super.error(exception);
}
