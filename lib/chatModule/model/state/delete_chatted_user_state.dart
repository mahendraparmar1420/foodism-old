/// File Name : delete_chatted_user_state.dart
/// Created by: Hardik Dangar
/// Created Date : 9-Nov-2022
/// Purpose : Delete Chatted User

import '../../../../base/base_ui_state.dart';
import '../entity/delete_chatted_user_response.dart';


class DeleteChattedUserState extends BaseUiState<ChattedUserDeleteResponse> {
  ChattedUserDeleteResponse? chattedUserDeleteResponse;

  DeleteChattedUserState();

  /// Loading state
  DeleteChattedUserState.loading() : super.loading();

  /// Completed state
  DeleteChattedUserState.completed(ChattedUserDeleteResponse chattedUserDeleteResponse)
      : super.completed(data: chattedUserDeleteResponse);

  /// Error state
  DeleteChattedUserState.error(
      dynamic exception, {
        this.chattedUserDeleteResponse,
      }) : super.error(exception);
}