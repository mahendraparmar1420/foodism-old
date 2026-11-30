/// File Name : chat_notification_state.dart
/// Created by: Hardik Dangar
/// Created Date : 20-Oct-2022
/// Purpose : Chat Notification

import '../../../../base/base_ui_state.dart';
import '../entity/chat_notification_response.dart';


class ChatNotificationState extends BaseUiState<chatNotificationResponse> {
  chatNotificationResponse? notificationResponse;

  ChatNotificationState();

  /// Loading state
  ChatNotificationState.loading() : super.loading();

  /// Completed state
  ChatNotificationState.completed(chatNotificationResponse notificationResponse)
      : super.completed(data: notificationResponse);

  /// Error state
  ChatNotificationState.error(
      dynamic exception, {
        this.notificationResponse,
      }) : super.error(exception);
}