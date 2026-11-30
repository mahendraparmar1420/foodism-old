/// File Name :deleteAccountRequestState.dart
/// Created by: Aatman shah
/// Created Date : 12-SEPT-2022
/// Purpose :for deleteAccountRequestState

import 'package:foodism/Screen/Settings/entity/deleteAccountReqResponse.dart';

import '../../../base/base_ui_state.dart';

class DeleteAccountRequestState extends BaseUiState<DeleteAccountResponse> {
  DeleteAccountResponse? deleteAccountResponse;

  DeleteAccountRequestState();

  /// Loading state
  DeleteAccountRequestState.loading() : super.loading();

  /// Completed state
  DeleteAccountRequestState.completed(DeleteAccountResponse deleteAccountResponse) : super.completed(data: deleteAccountResponse);

  /// Error state
  DeleteAccountRequestState.error(
      dynamic exception, {
        this.deleteAccountResponse,
      }) : super.error(exception);
}