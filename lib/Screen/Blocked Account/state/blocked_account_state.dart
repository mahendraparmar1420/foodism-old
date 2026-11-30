/// File Name : blocked_account_state.dart
/// Created by: Aatman Shah
/// Created Date : 10-SEPT-2022
/// Purpose : for blocked account state

import 'package:foodism/Screen/Blocked%20Account/entity/blocked_account_response.dart';

import '../../../base/base_ui_state.dart';

class BlockedAccountState extends BaseUiState<BlockedAccountResponse> {
  BlockedAccountResponse? blockedAccountResponse;

  BlockedAccountState();

  /// Loading state
  BlockedAccountState.loading() : super.loading();

  /// Completed state
  BlockedAccountState.completed(BlockedAccountResponse blockedAccountResponse) : super.completed(data: blockedAccountResponse);

  /// Error state
  BlockedAccountState.error(
      dynamic exception, {
        this.blockedAccountResponse,
      }) : super.error(exception);
}