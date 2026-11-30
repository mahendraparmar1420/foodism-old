///file name :- followers_state.dart
///Created By :- Devarshi Dhamecha
///Created Date :- 05/04/2022
///Purpose :- Subscribe State
import 'package:foodism/Screen/Followers%20Screen/model/entity/followers_response.dart';

import '../../../../base/base_ui_state.dart';

class SubscribeState extends BaseUiState<SubscribeResponse> {
  SubscribeResponse? subscribeResponse;

  SubscribeState();

  /// Loading state
  SubscribeState.loading() : super.loading();

  /// Completed state
  SubscribeState.completed(SubscribeResponse subscribeResponse)
      : super.completed(data: subscribeResponse);

  /// Error state
  SubscribeState.error(
    dynamic exception, {
    this.subscribeResponse,
  }) : super.error(exception);
}
