/// File Name :event_list_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 10-September-2022
/// Purpose : Event List State
import 'package:foodism/Screen/Home_screen/Filter/model/entity/cuisine_preference_response.dart';

import '../../../../../base/base_ui_state.dart';
import '../entity/event_list_response.dart';

class EventListState extends BaseUiState<EventListResponse> {
  EventListResponse? eventListResponse;

  EventListState();

  /// Loading state
  EventListState.loading() : super.loading();

  /// Completed state
  EventListState.completed(EventListResponse eventListResponse)
      : super.completed(data: eventListResponse);

  /// Error state
  EventListState.error(
      dynamic exception, {
        this.eventListResponse,
      }) : super.error(exception);
}
