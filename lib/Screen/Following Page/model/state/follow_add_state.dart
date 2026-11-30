///file name :- followers_state.dart
///Created By :- Devarshi Dhamecha
///Created Date :- 05/04/2022
///Purpose :- Subscribe State
import 'package:foodism/Screen/Following%20Page/model/entity/follow_add_response.dart';

import '../../../../base/base_ui_state.dart';

class FollowState extends BaseUiState<FollowResponse> {
  FollowResponse? followResponse;

  FollowState();

  /// Loading state
  FollowState.loading() : super.loading();

  /// Completed state
  FollowState.completed(FollowResponse followResponse)
      : super.completed(data: followResponse);

  /// Error state
  FollowState.error(
    dynamic exception, {
    this.followResponse,
  }) : super.error(exception);
}
