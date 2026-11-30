///file name :- followers_state.dart
///Created By :- Devarshi Dhamecha
///Created Date :- 05/04/2022
///Purpose :- Subscribe State
import 'package:foodism/Screen/Following%20Page/model/entity/following_response.dart';

import '../../../../base/base_ui_state.dart';

class FollowingState extends BaseUiState<FollowingResponse> {
  FollowingResponse? followingResponse;

  FollowingState();

  /// Loading state
  FollowingState.loading() : super.loading();

  /// Completed state
  FollowingState.completed(FollowingResponse followingResponse)
      : super.completed(data: followingResponse);

  /// Error state
  FollowingState.error(
    dynamic exception, {
    this.followingResponse,
  }) : super.error(exception);
}
