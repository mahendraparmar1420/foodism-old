/// File Name : block_user_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 13-SEPT-2022
/// Purpose : For Block User state
import 'package:foodism/Screen/Blocked%20Account/entity/block_user_response.dart';

import '../../../base/base_ui_state.dart';

class BlockedUserState extends BaseUiState<BlockUserResponse> {
  BlockUserResponse? blockUserResponse;

  BlockedUserState();

  /// Loading state
  BlockedUserState.loading() : super.loading();

  /// Completed state
  BlockedUserState.completed(BlockUserResponse blockUserResponse)
      : super.completed(data: blockUserResponse);

  /// Error state
  BlockedUserState.error(
    dynamic exception, {
    this.blockUserResponse,
  }) : super.error(exception);
}
