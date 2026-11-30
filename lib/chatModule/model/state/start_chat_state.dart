/// File Name : start_chat_state.dart
/// Created by: Hardik Dangar
/// Created Date : 19-Oct-2022
/// Purpose : Start chat

import '../../../../base/base_ui_state.dart';
import '../entity/start_chat_response.dart';


class StartChatState extends BaseUiState<ChatStartResponse> {
  ChatStartResponse? chatStartResponse;

  StartChatState();

  /// Loading state
  StartChatState.loading() : super.loading();

  /// Completed state
  StartChatState.completed(ChatStartResponse chatStartResponse)
      : super.completed(data: chatStartResponse);

  /// Error state
  StartChatState.error(
      dynamic exception, {
        this.chatStartResponse,
      }) : super.error(exception);
}