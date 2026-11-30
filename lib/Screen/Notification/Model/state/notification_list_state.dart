/// File Name :notification_list_state.dart
/// Created by: Devarshi Dhamecha
/// Created Date : 20-DECEMBER-2022
/// Purpose : Notification List State

import '../../../../../base/base_ui_state.dart';
import '../entity/notification_list_response.dart';


class NotificationListState extends BaseUiState<NotificationListResponse> {
  NotificationListResponse? notificationListResponse;

  NotificationListState();

  /// Loading state
  NotificationListState.loading() : super.loading();

  /// Completed state
  NotificationListState.completed(NotificationListResponse notificationListResponse)
      : super.completed(data: notificationListResponse);

  /// Error state
  NotificationListState.error(
      dynamic exception, {
        this.notificationListResponse,
      }) : super.error(exception);
}
