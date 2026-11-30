/// File Name : feed_back_state.dart
/// Created by: Hardik Dangar
/// Created Date : 04-OCT-2022
/// Purpose : Feed Back state

import '../../../../base/base_ui_state.dart';
import '../entity/feed_back_response.dart';


class FeedBackState extends BaseUiState<FeedBackResponse> {
  FeedBackResponse? feedBackResponse;

  FeedBackState();

  /// Loading state
  FeedBackState.loading() : super.loading();

  /// Completed state
  FeedBackState.completed(FeedBackResponse feedBackResponse)
      : super.completed(data: feedBackResponse);

  /// Error state
  FeedBackState.error(
      dynamic exception, {
        this.feedBackResponse,
      }) : super.error(exception);
}