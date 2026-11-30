/// File Name :event_view_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 12-September-2022
/// Purpose : Event View State
import 'package:foodism/Screen/Home_screen/Events/model/entity/event_view_response.dart';

import '../../../../../base/base_ui_state.dart';

class EventViewState extends BaseUiState<EventViewResponse> {
  EventViewResponse? eventViewResponse;

  EventViewState();

  /// Loading state
  EventViewState.loading() : super.loading();

  /// Completed state
  EventViewState.completed(EventViewResponse eventViewResponse)
      : super.completed(data: eventViewResponse);

  /// Error state
  EventViewState.error(
    dynamic exception, {
    this.eventViewResponse,
  }) : super.error(exception);
}
