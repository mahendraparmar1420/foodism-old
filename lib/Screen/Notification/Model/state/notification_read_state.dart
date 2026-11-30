/// File Name :notification_read_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 20-DECEMBER-2022
/// Purpose : Notification Read State

import '../../../../../base/base_ui_state.dart';
import '../entity/notification_read_response.dart';


class NotificationReadState extends BaseUiState<NotificationReadResponse> {
  NotificationReadResponse? notificationReadResponse;

  NotificationReadState();

  /// Loading state
  NotificationReadState.loading() : super.loading();

  /// Completed state
  NotificationReadState.completed(NotificationReadResponse notificationReadResponse)
      : super.completed(data: notificationReadResponse);

  /// Error state
  NotificationReadState.error(
      dynamic exception, {
        this.notificationReadResponse,
      }) : super.error(exception);
}
