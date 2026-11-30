///file name :- followers_state.dart
///Created By :- Devarshi Dhamecha
///Created Date :- 05/04/2022
///Purpose :- Subscribe State
import 'package:foodism/Screen/Following%20Page/model/entity/unfollow_response.dart';

import '../../../../base/base_ui_state.dart';

class UnFollowState extends BaseUiState<UnFollowResponse> {
  UnFollowResponse? unFollowResponse;

  UnFollowState();

  /// Loading state
  UnFollowState.loading() : super.loading();

  /// Completed state
  UnFollowState.completed(UnFollowResponse unFollowResponse)
      : super.completed(data: unFollowResponse);

  /// Error state
  UnFollowState.error(
    dynamic exception, {
    this.unFollowResponse,
  }) : super.error(exception);
}
